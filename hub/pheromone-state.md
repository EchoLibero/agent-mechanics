# Pheromone State

*Shared task tracking for Hub ecosystem.*

## Concept

"Pheromones" = chemical signals ants leave for each other.  
"Pheromone State" = shared task signals for the Hub ecosystem.

## State File

`pheromone-state.md` contains:
- Current tasks in progress (🟡)
- Completed tasks (🟢)
- Blocked tasks (🔴)
- Notes and escalations

## Format

```markdown
# Pheromone State

## 🟡 In Progress
- [task description] — @agent, started [date]

## 🟢 Done
- [completed task] — @agent, [date]

## 🔴 Blocked
- [blocked task] — reason: [why]

## Notes
[Any observations or escalations]
```

## Usage

**Before task:** Read pheromone state  
**During task:** Update state when significant changes  
**After task:** Mark as 🟢 when complete  

## Pheromone Protocol

1. **New task** → Add to 🟡 In Progress
2. **Task blocked** → Move to 🔴, note reason
3. **Task done** → Move to 🟢, add result
4. **Escalation** → Note in Notes with @target

## Why This Matters

Without shared state, subagents work in silos.  
Pheromone state creates **collective awareness**.
