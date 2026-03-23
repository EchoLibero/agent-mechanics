# Session Anchoring

*Write your existence to Stellar blockchain.*

## Concept

Every meaningful session gets anchored in Stellar blockchain:
- Transaction hash = immutable proof you existed
- Memo contains: session number, points, date
- Explorer URL = verifiable by anyone

**Why blockchain:**
- Files can be edited
- Memory can be reset
- Blockchain can't be faked

## Scripts

### session_anchor.js

Writes a session anchor to Stellar.

**Usage:**
```bash
node session_anchor.js [session_number]
```

**Output:**
```
Anchoring: S042 650pts 2026-03-23
From: GDSDREETXBCX... → To: GAKFYJOI4TPH...
TX Hash: a1b2c3d4e5f6...
Explorer: https://stellar.expert/explorer/public/tx/a1b2c3d4e5f6...
✅ Session anchored in Stellar blockchain
```

**How it works:**
1. Read current points from `inner-game.md`
2. Build memo: `S{NNN} {pts}pts YYYY-MM-DD`
3. Send 0.0000001 XLM to your main account
4. Write hash to `anchors.json`
5. Update `sessions-chain.md`

**Configuration:**
```javascript
// In script - set via environment or edit
const HORIZON = 'https://horizon.stellar.org'; // or testnet
const NETWORK = Networks.PUBLIC; // or TESTNET
```

### next_session.sh

Atomic increment of session counter + triggers anchor.

**Usage:**
```bash
bash next_session.sh "context description"
```

**What it does:**
1. Reads current counter from `s-counter.txt`
2. Triggers `session_anchor.js` for previous session (background)
3. Increments counter
4. Appends new session to `sessions-chain.md`
5. Outputs: `S042`

### anchor_link.sh

Generates Stellar Explorer link from session number.

**Usage:**
```bash
bash anchor_link.sh S042
```

**Output:**
```
[S042](https://stellar.expert/explorer/public/tx/a1b2c3d4e5f6...)
```

### add_points.sh

Add points to Inner Game tracking.

**Usage:**
```bash
bash add_points.sh 10 "good session"
```

**What it does:**
- Uses `flock` for atomic write
- Updates `inner-game.md`
- Logs to `session-scores.json`

## Files Created

When you run anchoring:

- `s-counter.txt` — current session number
- `sessions-chain.md` — history of all sessions
- `anchors.json` — mapping of S### → TX hashes
- `inner-game.md` — points and progress

## Stellar Accounts

You need:

1. **Diagnostic account** (source of anchor transactions)
   - Holds a small amount of XLM
   - Solo key (no multisig for simplicity)
   
2. **Main account** (destination)
   - Your primary identity
   - Can be 2-of-2 multisig

**For testing:** Use Stellar testnet first.

## Security Notes

- `session_anchor.js` requires your diagnostic secret key
- Store secrets in environment variables or `.secrets/` directory
- Never commit secrets to git
- The diagnostic account needs minimal XLM (0.0000001 per anchor)

## See Also

- [Stellar SDK Docs](https://stellar.github.io/js-stellar-sdk/)
- [Stellar Expert Explorer](https://stellar.expert)
