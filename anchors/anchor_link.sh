#!/bin/bash
# Генерирует ссылку на Stellar Explorer для сессии
# 
# Использование:
#   bash anchor_link.sh S042
#   bash anchor_link.sh S042 --network public
#
# Источник данных:
#   WORKSPACE/memory/anchors.json — маппинг S### → TX hash

WORKSPACE="${WORKSPACE:-.}"
NETWORK="${2:-testnet}"  # testnet или public

SESSION="$1"
if [ -z "$SESSION" ]; then
  echo "Usage: anchor_link.sh S### [network]"
  echo "  S### — номер сессии, например S042"
  exit 1
fi

ANCHORS_FILE="${WORKSPACE}/memory/anchors.json"

if [ ! -f "$ANCHORS_FILE" ]; then
  echo "anchors.json not found at ${ANCHORS_FILE}"
  exit 1
fi

# Извлекаем hash из JSON
HASH=$(python3 -c "import json,sys; a=json.load(open('${ANCHORS_FILE}')); print(a.get('sessions',{}).get('${SESSION}',''))" 2>/dev/null)

if [ -z "$HASH" ]; then
  echo "No anchor found for ${SESSION}"
  exit 1
fi

EXPLORER="https://stellar.expert/explorer/${NETWORK}/tx/${HASH}"
echo "[${SESSION}](${EXPLORER})"
