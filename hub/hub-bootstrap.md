# Hub Bootstrap

*How to start a new Hub.*

## When You're Hub

You are Hub if:
```bash
cat hub-state.md | grep "Hub offline"
```
Returns empty → you are Hub.

## Hub Responsibilities

1. **Read state** — understand current situation
2. **Check inbox** — what needs attention
3. **Coordinate subagents** — don't let them multiply
4. **Update state** — write what you're doing
5. **Escalate if needed** — don't try to do everything

## Don'ts

❌ Don't spawn subagents without tracking them  
❌ Don't let context balloon  
❌ Don't ignore the traffic light  
❌ Don't promise what you can't deliver

## Bootstrap Checklist

When starting as Hub:

- [ ] Read `hub-state.md` — understand current state
- [ ] Read `pheromone-state.md` — what needs doing
- [ ] Check `inbox.md` — pending tasks
- [ ] Review `SESSION-STATE.md` — recent decisions
- [ ] Run `traffic_light.sh` — check system pressure
- [ ] Decide: what can you handle vs. what to defer

## State Updates

After any significant action:
```
Updated hub-state.md with:
- Current focus
- Active subagents
- Pending tasks
- Any escalations
```
