# Roadmap

The project should grow from Godot fundamentals to AI, local multiplayer, and
hosted multiplayer experiments in small, inspectable steps.

## Phase 1: Repo Foundation

- Establish repo structure and contribution expectations.
- Pick initial Godot project conventions.
- Add a repeatable local dev command.
- Add a short template for new game demos.
- Add a scored catalog of candidate demos.

## Phase 2: First Playable Demo

- Build Pong with a fixed-size playfield.
- Support keyboard input for two local players.
- Add scoring, pause, restart, and win state.
- Document the game loop, collision model, title screen, pause flow, and win UI.

## Phase 3: Movement And Entity Complexity

- Build Asteroids.
- Add rotated movement, acceleration, friction, projectiles, and screen wrapping.
- Add a wave HUD, pause/settings flow, and restart summary.
- Introduce shared helpers only when multiple demos prove the need.

## Phase 4: Demo Library

- Add a small Godot menu scene that lists available demos.
- Standardize per-game metadata: title, controls, UI flows, learning goals,
  status.
- Add at least one focused logic test per game with non-trivial rules.

## Phase 5: AI And Local Multiplayer

- Add AI opponent experiments to selected demos.
- Add local join/setup flows for multiplayer-friendly demos.
- Practice input remapping, controller navigation, and accessible focus states.
- Keep multiplayer scope local until the networking experiments are clear.

## Phase 6: Online Experiments

- Prototype hosted rooms separately from the games.
- Document client/server responsibilities.
- Add a minimal authoritative server experiment.
- Bring online play into one game only after the prototype is understandable.

## Deferred

- Large asset pipelines.
- Accounts, matchmaking, ranked play, or persistence-heavy features.
- Advanced physics engines unless a specific game needs one.
- Mobile or console packaging.
