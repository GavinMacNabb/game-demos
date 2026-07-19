# Pong

## Goal

Create the first playable demo and establish the basic browser-game loop.

## Controls

- Left player: `W` and `S`
- Right player: `ArrowUp` and `ArrowDown`
- Pause: `Space`
- Restart: `R`

## Core Systems

- Game loop: fixed-step update with Canvas rendering.
- Input: keyboard state tracked per frame.
- Movement: vertical paddle movement clamped to the playfield.
- Collision: ball-to-wall and ball-to-paddle collision.
- Scoring: first player to the configured score wins.

## Implementation Notes

Pong should stay intentionally small. It is the place to learn timing, rendering,
input, and collision before introducing a shared engine.

## Next Improvements

- Add a playable Canvas version.
- Add configurable score limit.
- Add a basic AI paddle mode after local two-player works.
