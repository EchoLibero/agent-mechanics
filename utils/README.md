# Utilities

*Small tools that make agents work better.*

## traffic_light.sh

Context and contour status indicator.

**Usage:**
```bash
bash traffic_light.sh                    # Show status
bash traffic_light.sh --status          # Same
bash traffic_light.sh --contours 2     # Set open contours
bash traffic_light.sh --open "task"    # Open new contour
bash traffic_light.sh --close "task"   # Close contour
bash traffic_light.sh --context-pct 75 # Set context %
```

**Output:**
```
╔══════════════════════════════════════╗
║         🚦 СВЕТОФОР КОНТЕКСТА        ║
╠══════════════════════════════════════╣
║ Контуры:  🟢 контуров 1/2 → можно открыть ещё один
║ Контекст: 🟢 контекст 45% → норма
╠══════════════════════════════════════╣
║ ИТОГ: 🟢 GO — принимаю задачи
║ → норма
╚══════════════════════════════════════╝
```

**Why:**

Agents need limits. The traffic light provides:
- Visual feedback on system state
- Contour tracking (how many parallel tasks)
- Context pressure awareness

When context is high or contours are full, the signal changes.

## update_context_pct.sh

Updates context percentage for traffic light.

**Usage:**
```bash
bash update_context_pct.sh 65
```

Stores the context percentage for use by other scripts.

## Session Signal (tl_sig.sh)

Quick context percentage → traffic signal.

**Usage:**
```bash
bash tl_sig.sh
# Output: G0  (green, 0 contours)
# Output: Y1  (yellow, 1 contour)
# Output: R2  (red, 2 contours)
```

## Utility Design Principles

1. **Single purpose** — one tool, one job
2. **No dependencies** — works standalone
3. **Readable output** — humans can parse
4. **File-based state** — survives restarts

## Adding New Utilities

1. Single file (shell or JS)
2. README section in this file
3. Example usage
4. Error handling

## See Also

- `../anchors/` — session anchoring
- `../hub/` — Hub architecture
