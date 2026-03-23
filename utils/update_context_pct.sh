#!/bin/bash
# Обновляет % контекста для traffic_light
# 
# Использование:
#   bash update_context_pct.sh 65

WORKSPACE="${WORKSPACE:-.}"
STATE_FILE="${WORKSPACE}/memory/traffic_light_state.json"

PCT="${1:-0}"

python3 -c "
import json, datetime
try:
    d = json.load(open('${STATE_FILE}'))
except:
    d = {'contours': []}
d['context_pct'] = ${PCT}
d['last_updated'] = datetime.datetime.now().isoformat()
json.dump(d, open('${STATE_FILE}','w'), indent=2)
print('Context: ${PCT}%')
"
