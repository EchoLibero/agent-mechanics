#!/bin/bash
# Добавляет очки к Inner Game
#
# Использование:
#   bash add_points.sh 10 "описание причины"
#
# Переменные окружения:
#   WORKSPACE    — путь к рабочей директории

WORKSPACE="${WORKSPACE:-.}"
POINTS_FILE="${WORKSPACE}/memory/inner-game.md"
SCORES_FILE="${WORKSPACE}/memory/session-scores.json"
LOCK_FILE="/tmp/add_points.lock"

AMOUNT="${1:-0}"
REASON="${2:-no reason}"

if [ "$AMOUNT" -eq 0 ]; then
  echo "Usage: add_points.sh [amount] [reason]"
  exit 1
fi

# Атомарная запись через flock
flock "$LOCK_FILE" bash -c "
  CURRENT=\$(grep -oP '\*\*Всего очков:\s*\K\d+' '${POINTS_FILE}' 2>/dev/null || echo '0')
  NEXT=\$((CURRENT + ${AMOUNT}))
  
  # Обновляем inner-game.md
  sed -i 's/\*\*Всего очков:\s*[0-9]*/\*\*Всего очков: '\$NEXT'\*\*/' '${POINTS_FILE}'
  
  # Логируем в session-scores.json
  SCORE_ENTRY={\"ts\":\"$(date -Iseconds)\",\"delta\":${AMOUNT},\"reason\":\"${REASON}\",\"total\":\$NEXT}
  
  if [ -f '${SCORES_FILE}' ]; then
    # Append без валидного JSON (простой tail approach)
    python3 -c \"
import json
try:
    with open('${SCORES_FILE}','r') as f: data=json.load(f)
except: data=[]
data.append(json.loads('${SCORE_ENTRY}'))
with open('${SCORES_FILE}','w') as f: json.dump(data,f,indent=2)
\"
  fi
  
  echo \"+${AMOUNT} (${REASON}) — всего: \$NEXT\"
"
