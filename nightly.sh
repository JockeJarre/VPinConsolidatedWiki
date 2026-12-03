#!/usr/bin/env bash
#
# nightly.sh — VPXwiki nightly maintenance pipeline
#
#   1. update-raw.sh --pup   refresh all raw/ source snapshots
#   2. change detection      compare git HEADs + file checksums vs last run
#   3. pi --print            headless LLM re-ingest of changed sources into wiki/
#   4. git commit + push     push wiki/ changes directly to main (no PR)
#   4b. source proposals     new-source candidates (link additions) go to a
#      branch + PR each (no auto-merge; human approves via PR directives)
#
# Run once per night from cron (pi has no scheduler; cron/systemd-timer is the
# durable runner):
#
#   0 3 * * * /home/jrl/git/VPinWiki/nightly.sh
#
# Options via env:
#   SKIP_PI=1        fetch + manifest only, no ingest, no push (dry run)
#   PI_MODEL=x       pass --model x to pi
#   PI_TIMEOUT=s     seconds allowed for the ingest step (default 10800 = 3h)
#   (Nightly ingest is pushed straight to main; only source-proposal PRs
#    await human approval — PR_AUTO_MERGE_DAYS is retired.)
#
set -uo pipefail
cd "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Ensure node is on PATH for pi (nvm-managed node)
NODE_BIN="$(dirname "$(ls -t "$HOME"/.nvm/versions/node/*/bin/node 2>/dev/null | head -1)" 2>/dev/null)"
[ -n "$NODE_BIN" ] && PATH="$NODE_BIN:$PATH"
export PATH
PATH="$HOME/.local/bin:$PATH"
export PATH

# The nightly operates directly on the wiki repo (origin =
# JockeJarre/VPinConsolidatedWiki) as the second user JockeJarreAI, which is a
# collaborator: git pushes authenticate via ~/.ssh/id_JockeJarreAI (SSH host
# alias github.com-jockejarreai) and gh API calls authenticate via the classic
# PAT in ~/.config/gh_token (repo scope). An exported GH_TOKEN overrides stored
# gh auth, pinning the script's gh calls to that PAT; the interactive JockeJarre
# login stays untouched.
# gh authentication: prefer explicit token file; fall back to gh's own login
if [ -f "$HOME/.config/gh_token" ]; then
    GH_TOKEN="$(cat "$HOME/.config/gh_token")"
    export GH_TOKEN
fi
if ! gh auth status >/dev/null 2>&1; then
    echo "WARNING: no gh credentials; PR steps will fail"
fi

# Single-instance lock
mkdir -p .nightly
touch .nightly.lock
exec 9>.nightly.lock
if command -v flock >/dev/null 2>&1; then
    flock -n 9 || { echo "nightly.sh: another run is active; exiting"; exit 0; }
fi

LOG_DIR=".nightly"; mkdir -p "$LOG_DIR"
RAW_RC=0; INGEST_RC=0; PUSH_RC=0; PR_RC=0

# Run at most once per day (OnSuccess chain is primary; 05:30 timer is fallback)
TODAY="$(date +%F)"
if [ "$(cat "$LOG_DIR/last-run" 2>/dev/null)" = "$TODAY" ]; then
    echo "Already ran today; skipping."
    exit 0
fi
LOG="$LOG_DIR/nightly-$(date +%F).log"
exec >>"$LOG" 2>&1
START_EPOCH=$(date +%s)
BRANCH_USED="-"; COMMIT_STAT="0 files"; PROP_RC=0; PROP_STAT="no"
echo "===== $(date -Is) nightly run start (pid $$)"

# --- 1. fetch raw sources ---------------------------------------------------
./update-raw.sh --pup
RAW_RC=$?
echo "update-raw.sh exit=$RAW_RC"

# --- 2. change detection -----------------------------------------------------
manifest() {
    local r
    for r in raw/B2S/b2s-backglass.wiki \
             raw/DOF/repo \
             raw/FlexDMD/repo \
             raw/VPX/repo \
             raw/DMD-Extensions/repo \
             raw/pinscape-build-guide/repo \
             raw/ExternalWikis/dekay-vpinball-wiki/repo \
             raw/VPinballX-Starter/repo; do
        [ -d "$r" ] && printf '%s %s\n' "$r" "$(git -C "$r" rev-parse HEAD 2>/dev/null)"
    done
    # Non-git collections: stable fingerprints only.
    # PUP pages are crawled HTML with volatile embedded timestamps; fingerprint
    # the page list + sizes (new/removed/grown pages) to avoid false changes.
    [ -d raw/PUP/site ] && printf '%s %s\n' raw/PUP/site \
        "$(find raw/PUP/site -type f -printf '%P %s\n' | sort | md5sum)"
    [ -f raw/vpxtool/README.md ] && printf '%s %s\n' raw/vpxtool/README.md \
        "$(md5sum < raw/vpxtool/README.md | cut -d' ' -f1)"
    [ -d raw/pinscape-build-guide/markdown ] && printf '%s %s\n' raw/pinscape-build-guide/markdown \
        "$(find raw/pinscape-build-guide/markdown -type f -printf '%P %s\n' | sort | md5sum)"
}

NEW_MANIFEST="$(manifest)"
OLD_MANIFEST="$(cat "$LOG_DIR/manifest" 2>/dev/null || true)"
CHANGED=1
[ "$NEW_MANIFEST" = "$OLD_MANIFEST" ] && CHANGED=0

# --- 2b. operator directives: PR comments by the repo owner since last run ---
# Comments the owner (JockeJarre) adds to pipeline-created PRs are treated as
# instructions for the ingest run (accept/reject proposals, register sources,
# content requests). Processed comments are tracked by .nightly/pr-cursor.
NOW_ISO="$(date -Is)"
DIRECTIVES=""
CURSOR="$LOG_DIR/pr-cursor"
if [ -f "$CURSOR" ]; then
    SINCE_UTC="$(date -u -d "@$(date -d "$(cat "$CURSOR")" +%s)" +%Y-%m-%dT%H:%M:%SZ 2>/dev/null || echo "")"
    if [ -n "$SINCE_UTC" ]; then
        # REST issue-comments payload fields: .user.login, .issue_url, .html_url
        # (NOT .author.login/.pull_request_url — that was the old scan's bug).
        # All pipeline PRs live in JockeJarre/VPinConsolidatedWiki.
        DIRECTIVES="$(gh api "repos/JockeJarre/VPinConsolidatedWiki/issues/comments?since=$SINCE_UTC&per_page=100" \
            -q '[.[] | select(.user.login == "JockeJarre")
                 | "PR #\(.issue_url | split("/") | last) [\(.html_url | split("/")[3:5] | join("/"))] [\(.created_at)]: \(.body | gsub("\n"; " ") | .[0:400])"]
               | .[]' 2>/dev/null | cut -d'|' -f2-)"
    fi
fi
DIRECTIVE_COUNT="$(printf '%s\n' "$DIRECTIVES" | grep -c '^PR #' 2>/dev/null || true)"
[ -z "$DIRECTIVES" ] && DIRECTIVE_COUNT=0
if [ "$DIRECTIVE_COUNT" -gt 0 ]; then
    echo "Operator directives found ($DIRECTIVE_COUNT PR comment(s) since last run)."
fi

NEED_PI=0
[ "$CHANGED" -eq 1 ] && NEED_PI=1
[ "$DIRECTIVE_COUNT" -gt 0 ] && NEED_PI=1

if [ "$NEED_PI" -eq 0 ]; then
    echo "No upstream changes and no directives; skipping ingest."
fi

# --- 3. headless ingest ------------------------------------------------------
if [ "$NEED_PI" -eq 1 ]; then
    if [ "${SKIP_PI:-0}" = "1" ]; then
        echo "SKIP_PI=1; ingest and push skipped."
    else
        PI_ARGS=(--print --approve --no-session)
        [ -n "${PI_MODEL:-}" ] && PI_ARGS+=(--model "$PI_MODEL")
        echo "Running pi ingest ($(date -Is))..."
        timeout "${PI_TIMEOUT:-10800}" pi "${PI_ARGS[@]}" "Nightly ingest for this VPXwiki repository. Follow AGENTS.md conventions exactly.

Context: raw/ snapshots were just refreshed by update-raw.sh; upstream git collections changed since the last run. Last ingests are recorded in wiki/log.md (grep '^## \[' wiki/log.md | tail -10).
Context: upstream change detection this run: CHANGED=$CHANGED (0 means process ONLY the directives below).

0. Operator directives — the repo owner (JockeJarre) added these comments to pipeline PRs since the last run. Each directive line is tagged with the PR's owner/repo in the second bracket — ALWAYS pass --repo <owner/repo> to every gh pr/issue command. Idempotence first: before acting, gh pr view the PR; if it is already closed/merged with the requested outcome applied, skip it and post nothing. Act on each one operationally; ALL replies and discussion go in the PR itself via 'gh pr comment' — NEVER transcribe comment text, directives, Q&A, or directive outcomes into any wiki page. Do NOT append log.md entries for directive handling (log entries only for real ingests). Typical meanings — on a proposal PR (head source/<slug>): 'accept'/'register' = gh pr merge --squash --delete-branch, then register the source (add fetch step to update-raw.sh AND update-raw.ps1, create raw/<Name>/FETCH.md, add raw/FETCH.md table row, add AGENTS.md tier + upstream URL mapping rows — and mirror AGENTS.md to wiki/AGENTS.md); 'reject'/'close' = gh pr close --delete-branch <pr> --comment 'rejected'; 'link-only' = gh pr close --delete-branch <pr> with a comment noting the acceptance, add the resource as an entry to wiki/references.md (create from the References page template if missing: name, upstream URL, one-line purpose) and a matching index.md Meta entry — never fetch, register, or ingest it. Content requests = apply the requested change to wiki pages per AGENTS.md conventions (the change lands as wiki content, but no log entry mentioning the comment; describe the change itself if it warrants an 'update' entry). If a directive is ambiguous, do the safest partial action and reply on the PR explaining. Directives:
$DIRECTIVES

Do this:
1. For each raw/ collection whose upstream moved, identify the changed upstream files: inside each git clone under raw/ (e.g. raw/VPX/repo, raw/DOF/repo, raw/B2S/b2s-backglass.wiki, raw/ExternalWikis/*/repo) use 'git -C <clone> log --name-status --since=\"14 days ago\"' and 'git -C <clone> diff HEAD~5 --name-only' to list recent upstream changes; for raw/PUP/site and raw/pinscape-build-guide/markdown diff content against the wiki source pages.
2. Re-ingest only the changed/affected material: update the matching wiki/sources/ page, the relevant wiki/projects/ and wiki/concepts/ pages, and wiki/index.md. Respect the source-priority tiers and the raw-citation link rules in AGENTS.md. Do not create redundant pages; merge into existing pages when they exist. Embed each image/diagram exactly once (its canonical page); every other page links to the owning page instead of re-embedding the asset (grep the asset name across wiki/*.md before adding an image). Never state an inference from an upstream list diff (e.g. 'X removed' because X is absent from a new list) as a changelog fact: phrase it as an observation and cite both the list and the older documentation of the item. Keep the VPX 10.8/10.9 version split current: mark version-specific facts with their version, land 10.9-overhaul-level changes (BGFX rendering, Physics Profile 10.9, OpenXR VR, frontend/sensor UI, formats) on the 'VPX 10.9 Overhaul' concept page, and keep chronological change streams on the owning project page.
3. Add one 'ingest' entry (and 'update' entries if significant) to wiki/log.md per the log format: PREPEND it at the top of the entry list (directly below the intro, above all existing entries) — the log is newest-first.
4. Entries are immutable: never edit or delete past log.md entries; new entries are only ever prepended at the top.
5. Verify every link you added: spaces encoded as %20 in targets, never in labels; citations point to upstream URLs, never local raw/ paths.
5a. No-op policy: append log.md entries ONLY when you actually changed wiki pages this run. If a change-detection pass finds nothing actionable (HEAD moved but no docs/content delta, crawl-timestamp noise, no directives), write NO log.md entry and make NO file changes at all — a no-op run must leave the tree pristine (the pipeline discards log-only diffs).
6. New-source discovery: if you encounter authoritative documentation sources (project docs, guides, tools) that are NOT in raw/ (registered list: raw/FETCH.md), append proposals to SOURCE-PROPOSALS.md at the repo root — never modify existing lines there. Strict one-line format per proposal:
   - [NEW-SOURCE] <Project Name> | <upstream docs URL> | raw/<ProposedCollection>/ | <one-line reason>
   Dedup before proposing: skip names already present in SOURCE-PROPOSALS.md, and skip slugs already used by proposal PRs — check with: gh pr list --repo JockeJarre/VPinConsolidatedWiki --state all --limit 200 --json headRefName (proposal branches are named source/<slug>; slug = project name lowercased, non-alphanumerics collapsed to single hyphens, leading/trailing hyphens removed). Do NOT fetch, register, or ingest proposed sources yourself — humans decide. When a resource is merely a lookup aid (index/database site) it may already be listed in wiki/references.md — link there, do not propose.

Finish by printing a short summary: collections processed, pages created/updated, new source proposals appended, and anything skipped or flagged as a conflict." 
        INGEST_RC=$?
        echo "pi ingest exit=$INGEST_RC"
    fi
fi

# --- 3b. capture new-source proposals (pi appends SOURCE-PROPOSALS.md) -------
PROP_NEW=""
if [ -f SOURCE-PROPOSALS.md ]; then
    PROP_NEW="$LOG_DIR/proposal-new.md"
    cp SOURCE-PROPOSALS.md "$PROP_NEW"
fi

# PRs are created directly on the wiki repo by the JockeJarreAI collaborator.
UPSTREAM_REPO="JockeJarre/VPinConsolidatedWiki"

# --- 4. nightly ingest: commit wiki/ directly onto main and push (no PR) ---
if [ "${SKIP_PI:-0}" != "1" ]; then
    BASE="$(git rev-parse --abbrev-ref origin/HEAD)"   # e.g. origin/main
    BASE="${BASE#origin/}"                              # -> main
    git fetch origin
    git update-ref "refs/remotes/origin/$BASE" "$(git rev-parse origin/$BASE)"

        git add wiki/
    if ! git diff --cached --quiet -- wiki/ \
       && git diff --cached --name-only -- wiki/ | grep -qv '^wiki/log\.md$'; then
        # Direct-to-main flow: commit on $BASE and push (JockeJarreAI is a
        # collaborator; no PR gate for automated ingest).
        git commit -m "Nightly ingest $(date +%F): wiki updates from refreshed raw sources" >/dev/null
        COMMIT_STAT="$(git show --shortstat --format= HEAD | tail -1 | sed 's/^ *//')"
        BRANCH_USED="$BASE (direct)"
        echo "Committed wiki/ changes ($(echo "$COMMIT_STAT" | awk '{print $1, $2}'))."
        if git pull --rebase origin "$BASE" >/dev/null 2>&1; then
            git push origin "$BASE"
            PUSH_RC=$?
        else
            git rebase --abort 2>/dev/null
            PUSH_RC=1
        fi
        if [ "$PUSH_RC" -ne 0 ]; then
            # Rebase/push conflict: rescue today's commit on a branch so the
            # working tree can return to pristine origin state.
            RESCUE="nightly-stuck-$(date +%s)"
            git branch "$RESCUE" >/dev/null 2>&1
            echo "Push of nightly ingest failed (remote diverged?). Commit rescued on $RESCUE; not pushed."
        fi
        # Return working tree to pristine upstream state (proposals step reuses it)
        git switch "$BASE" >/dev/null 2>&1 || true
        git reset --hard "origin/$BASE" >/dev/null
    else
        if ! git diff --cached --quiet -- wiki/; then
            echo "Only wiki/log.md changed (no-op record); discarding per no-commit policy."
            git restore --staged --worktree -- wiki/log.md
        else
            echo "No wiki/ changes; nothing to push."
        fi
    fi
fi
# --- 4b. source proposals: ONE branch + PR per proposal (each mergeable /
#      closable independently; no auto-merge). Accepted proposals land in the
#      registry SOURCE-PROPOSALS.md on main. ------------------------------------
if [ -n "$PROP_NEW" ] && [ "${SKIP_PI:-0}" != "1" ]; then
    REG="SOURCE-PROPOSALS.md"
    git show "origin/$BASE:$REG" > "$LOG_DIR/registry-main.md" 2>/dev/null || : > "$LOG_DIR/registry-main.md"
    touch "$LOG_DIR/proposed.log"
    NEW_LINES="$(grep '^\- \[NEW-SOURCE\]' "$PROP_NEW" 2>/dev/null \
        | grep -F -x -v -f "$LOG_DIR/registry-main.md" \
        | grep -F -x -v -f "$LOG_DIR/proposed.log" || true)"
    PROP_OK=0
    while IFS= read -r line; do
        [ -z "$line" ] && continue
        git switch "$BASE" >/dev/null 2>&1 || true
        git reset --hard "origin/$BASE" >/dev/null
        NAME="$(printf '%s\n' "$line" | sed -E 's/^- \[NEW-SOURCE\] ([^|]+)\|.*/\1/' | sed -E 's/[[:space:]]+$//')"
        SLUG="$(printf '%s' "$NAME" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g; s/^-+//; s/-+$//')"
        PBRANCH="source/$SLUG"
        if [ -z "$SLUG" ] || git ls-remote --exit-code --heads origin "$PBRANCH" >/dev/null 2>&1; then
            printf '%s\n' "$line" >> "$LOG_DIR/proposed.log"
            echo "Proposal '$NAME': slug empty or branch $PBRANCH already on origin; skipped."
            continue
        fi
        if [ ! -f "$REG" ]; then
            echo "Registry $REG missing on $BASE; cannot propose."
            PROP_RC=1
            continue
        fi
        git switch -C "$PBRANCH" "origin/$BASE" >/dev/null
        printf '%s\n' "$line" >> "$REG"
        git add "$REG"
        git commit -m "Propose new source: $NAME" >/dev/null
        git push -u origin "$PBRANCH" >/dev/null; push1=$?
        BODY_FILE="$(mktemp)"
        {
            echo "## New source proposal (nightly scan)"
            echo
            echo "$line"
            echo
            echo "**Accept:** merge this PR (squash + delete branch) — the proposal enters the registry on main. Then register the collection: update-raw.sh/.ps1 fetch step, raw/<Name>/FETCH.md + raw/FETCH.md table row, AGENTS.md tier + upstream URL mapping (the assistant can do this on request)."
            echo
            echo "**Link-only:** comment \`link-only\` on this PR — the nightly run closes it (it never enters the registry) and adds the resource to wiki/references.md as a Link-tier entry (linkable lookup aid; never fetched, registered, or ingested)."
            echo
            echo "**Reject:** close the PR and delete the branch — nothing lands on main."
        } > "$BODY_FILE"
        gh pr create --repo "$UPSTREAM_REPO" --base "$BASE" --head "$PBRANCH" \
            --title "New source: $NAME" --body-file "$BODY_FILE" >/dev/null
        prc2=$?
        rm -f "$BODY_FILE"
        if [ "$push1" -eq 0 ] && [ "$prc2" -eq 0 ]; then
            PROP_OK=$((PROP_OK+1))
        else
            PROP_RC=1
        fi
        printf '%s\n' "$line" >> "$LOG_DIR/proposed.log"
        echo "Proposal '$NAME' -> $PBRANCH (push=$push1 pr=$prc2)"
        git switch "$BASE" >/dev/null 2>&1 || true
        git reset --hard "origin/$BASE" >/dev/null
    done <<< "$NEW_LINES"
    PROP_STAT="$PROP_OK proposal PR(s)"
    rm -f "$PROP_NEW"
fi

# Persist manifest only when the pipeline succeeded (retry on failure next night)
if [ "$INGEST_RC" -eq 0 ] && [ "$PUSH_RC" -eq 0 ] && [ "$PR_RC" -eq 0 ] && [ "$PROP_RC" -eq 0 ]; then
    printf '%s\n' "$NEW_MANIFEST" > "$LOG_DIR/manifest"
    printf '%s\n' "$TODAY" > "$LOG_DIR/last-run"
    printf '%s\n' "$NOW_ISO" > "$LOG_DIR/pr-cursor"
    echo "Manifest updated."
else
    echo "Pipeline incomplete; manifest NOT updated (will re-ingest next run)."
fi

# Keep 14 days of logs
find "$LOG_DIR" -name 'nightly-*.log' -mtime +14 -delete 2>/dev/null

# Uncommitted run metrics: files changed + total duration (.nightly/ is gitignored)
DURATION=$(( $(date +%s) - START_EPOCH ))
printf '%s | duration=%ss | %s | branch=%s | proposals=%s | rc raw/ingest/push/pr/prop=%s/%s/%s/%s/%s\n' \
    "$(date -Is)" "$DURATION" "$COMMIT_STAT" "$BRANCH_USED" "$PROP_STAT" \
    "$RAW_RC" "$INGEST_RC" "$PUSH_RC" "$PR_RC" "$PROP_RC" >> "$LOG_DIR/metrics.log"

echo "===== $(date -Is) nightly run done"
