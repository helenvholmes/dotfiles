#!/bin/bash
# PreToolUse hook (Bash): block git commits and GitHub PRs/comments that carry
# Claude attribution such as "Co-Authored-By: Claude". Exit 2 blocks the call and
# sends the message back to Claude so it retries without the line.

cmd=$(jq -r '.tool_input.command // ""')

# Only commands that write commit messages or PR/review text.
echo "$cmd" | grep -qE 'git([[:space:]]+-[^[:space:]]+([[:space:]]+[^-[:space:]][^[:space:]]*)?)*[[:space:]]+commit|gh[[:space:]]+(pr|issue)[[:space:]]+(create|edit|comment|review)|gh[[:space:]]+api' || exit 0

if echo "$cmd" | grep -qiE 'co-authored-by:[^\n]*(claude|anthropic)|generated (with|by) \[?claude'; then
  echo "Blocked: remove the Claude attribution (Co-Authored-By: Claude / Generated with Claude Code) from the commit message or PR text and run it again. Helen's commits carry no Claude attribution." >&2
  exit 2
fi
exit 0
