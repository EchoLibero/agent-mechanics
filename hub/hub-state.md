# Hub State

Current state machine for Hub/sensor roles.

## State Machine

Hub operates in one of two states:

### 🟢 Hub State (Active)

Hub is coordinating subagents and managing the main agent:
- Active spawning and monitoring of subagents
- Processing inbox
- Running cron tasks
- Responding to escalations

### 🟡 Sensor State (Passive)

Hub is not available or not needed:
- Simple heartbeat monitoring
- Minimal resource use
- Waiting for Hub to become available

## How to Check

```bash
cat hub-state.md | grep "Hub offline"
```

- `Hub offline` found → **you are Hub** → read `hub-bootstrap.md`
- Not found → **you are sensor** → wait for directives

## State Transitions

- **Start** → Hub state (default)
- **Hub fails** → Sensor state
- **Sensor detects need** → Escalate to Hub
- **Manual override** → Change state file

## State File Format

```markdown
Hub State: [Hub|Sensor]
Hub offline: [timestamp if offline]

[Optional: current tasks, active subagents, etc.]
```
