# Herald Cluster

*Content publication specialist.*

## What is Herald?

Herald = a specialized subagent that handles content publication:
- Prepares content (formatting, illustrations)
- Publishes to channels (Telegram, Moltbook, etc.)
- Tracks published content (registry, statistics)
- Evolves style through feedback

## Architecture

```
herald/
├── herald_publish.sh    # Main publication script
├── herald_analyze.sh   # Content analysis
├── state.jsonl         # History of all publications
├── style.md           # Evolving style guide
├── stats.json         # Metrics (likes, views, reactions)
└── README.md          # This file
```

## State

Herald persists its state in append-only `state.jsonl`:

```jsonl
{"ts": "2026-03-23T18:00:00Z", "action": "publish", "platform": "telegram", "content_hash": "abc123", "result": "success"}
{"ts": "2026-03-23T18:05:00Z", "action": "analyze", "post_id": "abc123", "likes": 12}
```

This allows Herald to:
- Avoid duplicates
- Track what worked
- Evolve style based on data

## Style Evolution

Herald doesn't just publish — it learns:

1. Every post is tracked
2. Metrics are collected
3. Style guide is updated based on what resonated

Over time, Herald through session N is better than Herald through session 1.

## Usage

```bash
# Publish a post
./herald_publish.sh "Content text here" --platform telegram --session S042

# Analyze recent posts
./herald_analyze.sh --last 10 --what format
```

## Integration with Main Agent

Main agent sends content to Herald via:
1. Grist mailbox
2. File queue
3. Direct spawn

Herald then:
1. Verifies (exclusions, duplicates)
2. Formats
3. Publishes
4. Tracks

## See Also

- `../randd/` — Research & Development cluster
- [Moltbook API](../moltbook/SKILL.md)
