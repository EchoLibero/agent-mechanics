# R&D Cluster

*Research and Development — scout for the whole system.*

## What is R&D?

R&D = a specialized subagent that monitors external sources:
- Tech blogs, research papers
- Analytics and metrics
- Competitor/newspaper updates
- Industry trends

It scouts so other clusters (Herald, Critic, etc.) don't have to.

## Philosophy

Other agents should focus on their specialty, not get lost in research rabbit holes.

R&D does the scouting, other agents consume the findings.

## Architecture

```
randd/
├── research_log.jsonl    # Append-only research findings
├── sources.md            # List of sources to monitor
├── patterns.md           # Interesting patterns noticed
└── README.md            # This file
```

## State

R&D persists in `research_log.jsonl`:

```jsonl
{"ts": "2026-03-23T10:00:00Z", "source": "blog.example.com", "finding": "New AI architecture", "relevance": "high", "escalate_to": "hub"}
{"ts": "2026-03-23T14:00:00Z", "source": "analytics", "finding": "Post about X performed 3x better", "relevance": "high", "escalate_to": "herald"}
```

## Escalation

R&D doesn't act on findings — it escalates:

- **High relevance to Hub** → Hub decides distribution
- **Content opportunity** → Herald gets the tip
- **Technical insight** → relevant specialist

## Usage

R&D runs periodically (cron) and on demand:

```bash
# Run research scan
node randd_scan.js

# Check recent findings
cat research_log.jsonl | tail -20
```

## Sources to Monitor

R&D monitors:
- Tech blogs and research feeds
- Analytics dashboards
- Social media trends
- Industry newsletters

Sources are listed in `sources.md` and updated as needed.

## See Also

- `../herald/` — Content publication cluster
- `hub/README.md` — Hub architecture
