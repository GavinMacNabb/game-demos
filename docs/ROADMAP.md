# Roadmap

The project should grow from local fundamentals to online-capable architecture in
small, inspectable steps.

## Phase 1: Repo Foundation

- Establish repo structure and contribution expectations.
- Pick a lightweight browser stack.
- Add a repeatable local dev command.
- Add a short template for new game demos.

## Phase 2: First Playable Demo

- Build Pong with a fixed-size playfield.
- Support keyboard input for two local players.
- Add scoring, pause, restart, and win state.
- Document the game loop and collision model.

## Phase 3: Movement And Entity Complexity

- Build Asteroids.
- Add rotated movement, acceleration, friction, projectiles, and screen wrapping.
- Introduce shared helpers only when Pong and Asteroids both benefit.

## Phase 4: Demo Library

- Add a small home screen that lists available demos.
- Standardize per-game metadata: title, controls, learning goals, status.
- Add at least one focused logic test per game with non-trivial rules.

## Phase 5: Online Experiments

- Prototype WebSocket rooms separately from the games.
- Document client/server responsibilities.
- Add a minimal authoritative server experiment.
- Bring online play into one game only after the prototype is understandable.

## Deferred

- Large asset pipelines.
- Accounts, matchmaking, ranked play, or persistence-heavy features.
- Advanced physics engines unless a specific game needs one.
- Mobile app packaging.
