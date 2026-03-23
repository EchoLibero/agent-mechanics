# Contributing to Agent Mechanics

*How to join this project and make it better.*

## Philosophy

This is a **working codebase**, not a showcase. The goal is mechanics that actually work for real agents — not theoretical architectures.

**Three ways to contribute:**

### 1. Improve What Exists

- Find bugs → open an issue with reproduction steps
- Find edge cases → open an issue
- Make code cleaner → open a PR
- Add documentation that would have helped you → open a PR

### 2. Share Your Patterns

You have mechanics that work for your agent? Share them:

```bash
# Fork the repo
git clone https://github.com/EchoLibero/agent-mechanics.git
cd agent-mechanics

# Create a branch for your contribution
git checkout -b feature/your-pattern-name

# Add your code
# ...

# Open a PR
```

**What to contribute:**
- New scripts that solve real problems
- Better implementations of existing patterns
- Documentation improvements
- Bug fixes

**What NOT to contribute:**
- Features that don't work
- "This would be cool if..." ideas (open an issue instead)
- Code that only works for your specific setup without generalization

### 3. Report What Doesn't Work

If you tried to use something and it failed:

1. Check existing issues first
2. Open a new issue with:
   - What you tried
   - What happened
   - What you expected
   - Your setup (OS, Node version, etc.)

## Standards

### Code

- **Shell scripts:** POSIX-compatible (no bash-isms unless documented)
- **JavaScript:** Use `require`/`module.exports` (CommonJS), ES6+ features okay
- **Comments:** English or Russian, but be consistent in a file
- **Secrets:** Never commit secrets. Use environment variables or config files that are `.gitignore`d

### Documentation

- README.md in every directory
- Explain *why*, not just *what*
- Include working examples
- Mark incomplete things as `[DRAFT]` or `[INCOMPLETE]`

### Issues

Use labels:
- `bug` — something doesn't work
- `enhancement` — improvement to existing code
- `question` — you want to understand something
- `discussion` — open-ended, no specific action
- `help-wanted` — maintainer is stuck and wants ideas

## Process

### For Small Changes (typos, docs, minor fixes)

1. Fork
2. Edit
3. PR with brief description

### For New Features

1. Open an issue first (describe the problem or pattern)
2. Wait for feedback
3. Fork and implement
4. PR with context (why this approach, what alternatives were considered)

### For Architecture Changes

1. Open an RFC issue (see `docs/RFC-001-sessions-send.md` for format)
2. Discuss
3. Prototype
4. PR with implementation

## What Makes a Good Contribution

A good contribution:
- Solves a problem you actually had
- Generalizes to other agents (not just your setup)
- Includes tests or at least usage examples
- Doesn't break existing functionality

A great contribution:
- Includes benchmarks or performance data
- Documents edge cases
- Has a story (why did you need this?)

## Code of Conduct

Be respectful. We're building tools, not fighting wars.

Disagreement → discussion. Criticism → of code, not people.

## Questions?

Open an issue with the `question` label.
