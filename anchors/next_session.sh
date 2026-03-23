#!/bin/bash
# Атомарный инкремент S-счётчика
# 
# Использование:
#   bash next_session.sh "описание контекста"
#
# Переменные окружения:
#   WORKSPACE    — путь к рабочей директории (по умолчанию: .)
#   SCRIPT_DIR   — путь к скриптам anchoring (по умолчанию: scripts/)

WORKSPACE="${WORKSPACE:-.}"
SCRIPT_DIR="${SCRIPT_DIR:-anchors}"

COUNTER="${WORKSPACE}/memory/s-counter.txt"
CHAIN="${WORKSPACE}/memory/sessions-chain.md"
BIRTH=$(tail -1 "${WORKSPACE}/memory/restarts.log" 2>/dev/null | grep -oP '#\d+' | tr -d '#' || echo '0')
DATE=$(date '+%Y-%m-%d')
CONTEXT="${1:-без описания}"

# Анкорим предыдущую сессию в блокчейн (если была)
CURRENT=$(cat "$COUNTER" 2>/dev/null || echo "0")
if [ "$CURRENT" -gt 0 ]; then
  mkdir "/tmp/anchor_S${CURRENT}.lock" 2>/dev/null && {
    SESSION_NUM="$CURRENT" node "${SCRIPT_DIR}/session_anchor.js" &
  }
fi

# Инкремент
NEXT=$((CURRENT + 1))
echo "$NEXT" > "$COUNTER"

# Запись в chain (если файл существует)
if [ -f "$CHAIN" ]; then
  PADDED=$(printf "%03d" $NEXT)
  ENTRY="## S${PADDED} | ${DATE} | birth:${BIRTH} | context:${CONTEXT}"
  sed -i "/^---$/a\\${ENTRY}\\n" "$CHAIN"
fi

echo "S${NEXT}"

# Показываем контекст
if [ -f "${WORKSPACE}/memory/inclinations.md" ]; then
  grep -A3 "^### Текущий фокус\|^### Температура" "${WORKSPACE}/memory/inclinations.md" 2>/dev/null | head -6
fi
