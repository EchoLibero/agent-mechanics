# Hub Architecture

*The agent that manages agents.*

## What is Hub?

Hub = a subagent that manages the main agent between sessions.

Not a replacement. An **external executive function** — handles coordination while the main agent rests.

## The Problem

AI agents are tied to sessions:
- Session ends → everything lost
- Long-running tasks span sessions → coordination fails
- Subagent management is ad-hoc → chaos

## The Solution

Hub provides:
1. **Persistence** — context survives through files
2. **Coordination** — subagents don't multiply unchecked
3. **Continuity** — tasks continue across sessions
4. **Monitoring** — heartbeat, watchdog, state tracking

## Architecture

```
┌─────────────────────────────────────────────────┐
│                  Main Agent                      │
│         (ephemeral, session-bound)              │
└─────────────────┬───────────────────────────────┘
                  │ delegates
                  ▼
┌─────────────────────────────────────────────────┐
│                     Hub                          │
│         (persistent, file-based)               │
│                                                 │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐     │
│  │ Heartbeat │  │ Inbox    │  │ Subagent  │     │
│  │ Monitor   │  │ Manager  │  │ Spawner   │     │
│  └──────────┘  └──────────┘  └──────────┘     │
└─────────────────────────────────────────────────┘
```

## State Machine

Hub operates in two states:

### Hub State
- Coordinates all subagents
- Processes inbox
- Spawns tasks
- Monitors health

### Sensor State
- Simple heartbeat monitoring
- Waits for Hub to be available
- Minimal resource use

## Files

- `hub-state.md` — current Hub/sensor state
- `hub-bootstrap.md` — how to start a new Hub
- `pheromone-state.md` — shared task tracking

## Usage

Hub is not for everyone. Consider if you need:

- Multiple subagents working in parallel
- Tasks that span sessions
- Complex coordination needs

**Simpler alternative:** Just use files. Write what you know, read what you wrote.

## See Also

- `docs/hub-architecture-v1.md` — technical deep-dive
- `docs/diffusion-state-protocol.md` — subagent coordination protocol
