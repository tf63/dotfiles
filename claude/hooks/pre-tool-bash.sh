#!/bin/bash

set -euo pipefail

INPUT=$(cat)
COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command // empty')

DENIED_FILES=(
  ".env"
  ".env.production"
)

for denied_file in "${DENIED_FILES[@]}"; do
  if echo "$COMMAND" | grep -Fq -- "$denied_file"; then
    echo "アクセスが禁止されたパスです: ${denied_file}。実行しようとしたコマンド: ${COMMAND}" >&2
    exit 2
  fi
done

CONFIG_FILE="$HOME/.claude/vetol.json"

if [ ! -f "$CONFIG_FILE" ]; then
  jq -n --arg cfg "$CONFIG_FILE" '{
    hookSpecificOutput: {
      hookEventName: "PreToolUse",
      permissionDecision: "deny",
      permissionDecisionReason: ("vetol がセットアップされていません。ユーザーに確認してください: " + $cfg)
    }
  }'
  exit 2
fi

if DETAIL=$(vetol --config "$CONFIG_FILE" "$COMMAND" 2>&1 >/dev/null); then
  exit 0
fi

REASON="コマンドを実行できません: ${COMMAND}
${DETAIL}
実行できないことをユーザーに通知してください。"

echo "$REASON" >&2
exit 2
