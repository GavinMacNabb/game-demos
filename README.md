# Game Demos

Small, focused Godot games for learning game development fundamentals one demo
at a time.

The repo starts with classic local games such as Pong and Asteroids, then grows
toward reusable systems for menus, input, game state, persistence, AI opponents,
local multiplayer, and eventually hosted multiplayer experiments. Each game
should stay demo-sized: playable, readable, and easy to change.

## Goals

- Build simple Godot games that can run locally.
- Keep each demo small enough for a developer to understand in one sitting.
- Document the design decisions, UI flows, and learning goals for every game.
- Extract shared helpers only after two or more games need the same behavior.
- Prepare for future online features without making early demos complicated.

## Repo Layout

```text
docs/
  ROADMAP.md          Project phases and milestone order.
  GAME_IDEAS.md       Scored catalog of candidate demos.
  GAME_TEMPLATE.md    Checklist for adding a new game demo.
games/
  pong/               First planned demo.
  asteroids/          Planned movement and entity demo.
  shared/             Shared Godot helpers, added only when useful.
experiments/
  online/             Future prototypes for networking and synchronization.
```

## Development Principles

- Prefer Godot scenes, nodes, signals, resources, and editor-friendly workflows.
- Keep game loops deterministic where practical.
- Treat menus, HUDs, pause flows, settings, and player interaction as core game
  design, not late polish.
- Separate simulation state from presentation once a game becomes more than a
  toy.
- Make local multiplayer and AI experiments work before hosted multiplayer.
- Add tests around reusable logic, not around every animation frame.
- Keep setup lightweight so demos remain easy to clone and run.

## Planned Games

See `docs/GAME_IDEAS.md` for the broader scored catalog. The recommended first
wave is:

1. Pong: input, collision, scoring, pause/win flow, local two-player controls.
2. Breakout: bricks, level select, lives/score HUD, game-over flow.
3. Snake: grid movement, deterministic ticks, difficulty and restart flow.
4. Asteroids: rotation, thrust, projectiles, wrapping, spawning, wave UI.
5. Space Invaders: formations, shields, lives, wave flow, score UI.
6. Frogger or Bomberman-like: tile hazards or local multiplayer setup.

## Future Online Direction

Online work should be introduced through focused experiments before it is added
to individual games. The likely progression is:

1. Local same-keyboard multiplayer.
2. AI opponents for selected demos.
3. Local network state sync experiment.
4. Lobby and room prototype.
5. Authoritative server simulation for one simple game.
6. Rollback or prediction experiments if needed.

## Current Status

This repo is in planning/scaffolding mode. The next step is to establish the
initial Godot project conventions and implement Pong as the first playable demo.
