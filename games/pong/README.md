# Pong

## Goal

Create the first playable demo and establish the basic Godot game loop.

## Controls

- Left player: `W` and `S`
- Right player: `ArrowUp` and `ArrowDown`
- Pause: `Space`
- Restart: `R`

## Core Systems

- Game loop: fixed-step update with Godot rendering.
- Input: keyboard state tracked per frame.
- Movement: vertical paddle movement clamped to the playfield.
- Collision: ball-to-wall and ball-to-paddle collision.
- Scoring: first player to the configured score wins.
- UI: title screen, score HUD, pause menu, win screen, and restart flow.

## Implementation Notes

Pong should stay intentionally small. It is the place to learn timing, rendering,
input, collision, and basic player-facing UI before introducing shared systems.

## Next Improvements

- Add a playable Godot version.
- Add configurable score limit.
- Add a basic AI paddle mode after local two-player works.
