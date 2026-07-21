# Snake

## Goal

Create a classic single-player Snake demo that teaches deterministic grid
movement, input buffering, food spawning, growth, collision, scoring, restart
flow, and high-score persistence.

## Controls

- Change direction: keyboard directional input.
- Confirm menu action: keyboard confirm input.
- Pause: keyboard pause input.
- Restart: keyboard restart input.

## Core Systems

- Game loop: deterministic timer-driven grid ticks.
- Input: buffered direction changes and menu navigation.
- Movement: snake advances one grid cell per tick.
- Collision: wall collision and self-collision end the run.
- Scoring: food increases score and snake length.
- UI: title flow, score HUD, high-score display, pause, game over, and restart.

## Implementation Notes

Snake should stay compact and deterministic. It is a good place to practice
clean state updates, predictable input buffering, and simple persistent best
score data.

## Next Improvements

- Add a playable Godot version.
- Add high-score persistence.
- Tune board size and tick speed.
