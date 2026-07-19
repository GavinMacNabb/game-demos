# Game Demos

Small, focused browser games for learning game development fundamentals one demo
at a time.

The repo starts with classic local games such as Pong and Asteroids, then grows
toward reusable systems for menus, input, game state, persistence, and eventually
online multiplayer experiments. Each game should stay demo-sized: playable,
readable, and easy to change.

## Goals

- Build simple games that can run locally in a browser.
- Keep each demo small enough for a developer to understand in one sitting.
- Document the design decisions and learning goals for every game.
- Extract shared helpers only after two or more games need the same behavior.
- Prepare for future online features without making early demos complicated.

## Repo Layout

```text
docs/
  ROADMAP.md          Project phases and milestone order.
  GAME_TEMPLATE.md    Checklist for adding a new game demo.
games/
  pong/               First planned demo.
  asteroids/          Second planned demo.
  shared/             Shared browser-game helpers, added only when useful.
experiments/
  online/             Future prototypes for networking and synchronization.
```

## Development Principles

- Prefer plain browser technology first: HTML, CSS, TypeScript, and Canvas.
- Keep game loops deterministic where practical.
- Separate simulation state from rendering once a game becomes more than a toy.
- Make local multiplayer work before online multiplayer.
- Add tests around reusable logic, not around every animation frame.
- Keep setup lightweight so demos remain easy to clone and run.

## Planned Games

1. Pong: input, collision, scoring, game loop basics, local two-player controls.
2. Asteroids: rotation, thrust, projectiles, wrapping, spawning, object pooling.
3. Breakout: bricks, levels, paddle control, simple level data.
4. Snake: grid movement, deterministic ticks, restart flow.
5. Top-down arena: entities, health, pickups, simple AI.

## Future Online Direction

Online work should be introduced through focused experiments before it is added
to individual games. The likely progression is:

1. Local same-keyboard multiplayer.
2. Local network state sync experiment.
3. WebSocket lobby and room prototype.
4. Authoritative server simulation for one simple game.
5. Rollback or prediction experiments if needed.

## Current Status

This repo is in planning/scaffolding mode. The next step is to choose the initial
browser stack and implement Pong as the first playable demo.
