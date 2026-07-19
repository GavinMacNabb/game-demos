# Online Experiments

This directory is for networking prototypes before online behavior is attached
to a game.

## Learning Order

1. WebSocket echo server and browser client.
2. Room creation and join flow.
3. Shared timer and ready state.
4. Authoritative server state for a tiny simulation.
5. Latency, prediction, and reconciliation notes.

## Rules

- Keep experiments separate from playable games until the contract is clear.
- Document message shapes before wiring them into a game.
- Prefer one tiny experiment per networking idea.
