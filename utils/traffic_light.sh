#!/bin/bash
# Светофор контекста и контуров
#
# Использование:
#   bash traffic_light.sh                    # авто-режим
#   bash traffic_light.sh --contours N      # задать кол-во контуров
#   bash traffic_control.sh --context-pct PCT # задать % контекста
#   bash traffic_light.sh --open "задача"    # открыть контур
#   bash traffic_light.sh --close "задача"   # закрыть контур
#   bash traffic_light.sh --status           # показать статус

WORKSPACE="${WORKSPACE:-.}"
DESKTOP="${WORKSPACE}/memory/desktop.md"
STATE_FILE="${WORKSPACE}/memory/traffic_light_state.json"
SESSION_STATE="${WORKSPACE}/memory/SESSION-STATE.md"

# --- Параметры ---
MAX_CONTOURS=2
WARN_CONTEXT=60
CRIT_CONTEXT=80

# --- Читаем состояние ---
if [ -f "$STATE_FILE" ]; then
    OPEN_CONTOURS=$(python3 -c "import json; d=json.load(open('$STATE_FILE')); print(len(d.get('contours',[])))" 2>/dev/null || echo 0)
else
    OPEN_CONTOURS=0
    echo '{"contours": [], "last_updated": ""}' > "$STATE_FILE"
fi

# --- Разбираем аргументы ---
ACTION="status"
CONTEXT_ARG=""

while [[ $# -gt 0 ]]; do
    case $1 in
        --contours) OPEN_CONTOURS=$2; shift 2;;
        --context-pct) CONTEXT_ARG=$2; shift 2;;
        --open) ACTION="open"; TASK_ARG="$2"; shift 2;;
        --close) ACTION="close"; TASK_ARG="$2"; shift 2;;
        --status) ACTION="status"; shift;;
        *) shift;;
    esac
done

# --- Открыть контур ---
if [ "$ACTION" = "open" ]; then
    python3 -c "
import json, datetime
d = json.load(open('$STATE_FILE'))
d['contours'].append('$TASK_ARG')
d['last_updated'] = datetime.datetime.now().isoformat()
json.dump(d, open('$STATE_FILE','w'), ensure_ascii=False, indent=2)
"
fi

# --- Закрыть контур ---
if [ "$ACTION" = "close" ]; then
    python3 -c "
import json, datetime
d = json.load(open('$STATE_FILE'))
d['contours'] = [c for c in d['contours'] if '$TASK_ARG' not in c]
d['last_updated'] = datetime.datetime.now().isoformat()
json.dump(d, open('$STATE_FILE','w'), ensure_ascii=False, indent=2)
"
    OPEN_CONTOURS=$(python3 -c "import json; d=json.load(open('$STATE_FILE')); print(len(d.get('contours',[])))")
fi

# --- Контекстный сигнал ---
PCT=${CONTEXT_ARG:-0}
if [ "$PCT" -ge "$CRIT_CONTEXT" ]; then
    CTX_SIGNAL="🔴"; CTX_MSG="${PCT}% → STAGED SHUTDOWN"
elif [ "$PCT" -ge "$WARN_CONTEXT" ]; then
    CTX_SIGNAL="🟡"; CTX_MSG="${PCT}% → режим сохранения"
else
    CTX_SIGNAL="🟢"; CTX_MSG="${PCT}% → норма"
fi

# --- Контурный сигнал ---
if [ "$OPEN_CONTOURS" -ge "$MAX_CONTOURS" ]; then
    CONTOUR_SIGNAL="🔴"; CONTOUR_MSG="${OPEN_CONTOURS}/${MAX_CONTOURS}"
elif [ "$OPEN_CONTOURS" -ge 1 ]; then
    CONTOUR_SIGNAL="🟡"; CONTOUR_MSG="${OPEN_CONTOURS}/${MAX_CONTOURS}"
else
    CONTOUR_SIGNAL="🟢"; CONTOUR_MSG="${OPEN_CONTOURS}/${MAX_CONTOURS}"
fi

# --- Итоговый ---
if [[ "$CONTOUR_SIGNAL" == "🔴" ]] || [[ "$CTX_SIGNAL" == "🔴" ]]; then
    FINAL="🔴 STOP"; RECOMMEND="закрыть контур"
elif [[ "$CONTOUR_SIGNAL" == "🟡" ]] || [[ "$CTX_SIGNAL" == "🟡" ]]; then
    FINAL="🟡 CAUTION"; RECOMMEND="завершить текущее"
else
    FINAL="🟢 GO"; RECOMMEND="норма"
fi

echo "╔═══════════════════════════════╗"
echo "║   🚦 СВЕТОФОР               ║"
echo "╠═══════════════════════════════╣"
echo "║ Контуры:  $CONTOUR_SIGNAL $CONTOUR_MSG"
echo "║ Контекст: $CTX_SIGNAL $CTX_MSG"
echo "╠═══════════════════════════════╣"
echo "║ ИТОГ: $FINAL"
echo "║ → $RECOMMEND"
echo "╚═══════════════════════════════╝"
