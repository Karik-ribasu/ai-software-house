# Spot3 Streaming + Custody MVP

**Off-chain billing with batch on-chain payouts**

## Overview

Spot3 is a streaming platform MVP designed to enable scalable, fair, and efficient music monetization using an off-chain execution model and on-chain settlement.

The system separates real-time playback accounting from financial settlement, ensuring low latency for users and cost efficiency for payouts.

## Architecture Summary

| Layer | Responsibility |
|-------|----------------|
| **Off-chain** (backend + database) | Playback tracking, usage calculation, balance management, ledger accounting |
| **On-chain** (smart contract) | User deposits, withdrawals, batch payouts to artists |

Implementation baseline for the on-chain layer: **Solidity** contracts, **Hardhat** for local development and for **unit and integration** contract tests, and **Base** as the production L2 for deployment — aligned with `CURSOR.md` and `team-manifest.json`.

The database acts as the **single source of truth** for all runtime and financial state.

## Database (Supabase / PostgreSQL)

### Core entities

- **Users**
- **Tracks**
- **Playback Sessions**
- **Financial Ledger**
- **Artist Balances**

All off-chain computation and reconciliation depend on this structure.

## Economic Model

- Users deposit arbitrary amounts (e.g., $5, $10).
- Consumption is **time-based**.

### Rate

- **$0.00003 per second**
- Payments scale linearly with listening time.
- Distribution is **user-centric**: only artists actually listened to receive funds.

## Streaming Logic (Off-chain)

### Playback sessions

Each playback interaction creates a session:

- **Start:** play  
- **End:** pause or end  

### Usage calculation

```
seconds_played = end_time - start_time

if seconds_played < minimum_threshold:
    ignore

amount = seconds_played * rate
```

A **minimum threshold** (e.g., 10 seconds) is required to prevent abuse.

## Balance Control (critical component)

### Problem

Users could attempt to:

- Spend funds externally  
- Continue playback without sufficient balance  

### Solution

An **off-chain balance locking** system.

### Balance definitions

| Field | Meaning |
|-------|---------|
| `balance_total` | Total deposited (on-chain) |
| `balance_available` | Usable for playback |
| `balance_locked` | Reserved during active sessions |

### Playback flow with locking

1. **On play:** estimate cost and lock funds — decrease `balance_available`, increase `balance_locked`.
2. **During playback:** no blockchain interaction; time tracked off-chain.
3. **On pause:** compute actual cost, deduct from total, release unused locked funds.
4. **Insufficient balance:** playback is blocked.

## Financial ledger

All financial activity is recorded in a ledger. Each entry includes:

- `user_id`
- `artist_id`
- `track_id`
- `seconds_played`
- `amount`
- **status:** `pending` → `processing` → `paid`

The ledger enables:

- Auditing  
- Reconciliation  
- Payout aggregation  

## Batch payout system (on-chain)

### Purpose

Avoid high gas costs from microtransactions.

### Process

1. Aggregate unpaid balances: `SUM(amount) GROUP BY artist_id`
2. Execute payout: `batchPayout(artists[], amounts[])`
3. Update ledger status: `pending` → `processing` → `paid`

### Execution strategy

Batch payouts can be triggered:

- **Periodically** (e.g., every 5–15 minutes), and/or  
- When a **minimum payout threshold** is reached  

## Full system flow

1. User deposits funds → smart contract  
2. Backend registers balance  
3. User starts playback → backend creates session and locks balance  
4. User listens to music  
5. User pauses playback → backend calculates usage, debits user, credits artist (ledger)  
6. Cron job aggregates balances  
7. Batch payout executed on-chain  
8. Artists receive funds  

## Anti-fraud measures

Minimum protections:

- Enforce **minimum playback duration** (e.g., 10 seconds)  
- Ignore **rapid skips**  
- Prevent **looping abuse** of the same track  
- **Restrict concurrent sessions** per user  
- Optional **withdrawal delay**  

## Performance constraints

- **No blockchain interaction during playback**
- All real-time operations must be **off-chain**
- Blockchain usage limited to:
  - Deposits  
  - Withdrawals  
  - Batch payouts  

## Custody model

- Funds are held in a **smart contract**
- Backend **mirrors balances** and enforces logic
- Withdrawals require **backend validation**

## Design principles

- Separate **real-time execution** from **settlement**
- Optimize for **scalability** and **low latency**
- **Minimize** on-chain operations
- Ensure **financial integrity** via the ledger system

## Non-goals (MVP)

The following are **explicitly excluded**:

- Real-time blockchain interaction during playback  
- Wallet-based validation for streaming access  
- Per-play or per-event on-chain transactions  
- Streaming payment protocols (e.g., Superfluid)  

## Objective

Deliver a system that:

- Scales efficiently  
- Provides instant playback  
- Maintains financial consistency  
- Prevents abuse  
- Ensures fair and transparent artist compensation  
