# Breakout

## Goal

Create a playable brick-breaking demo that teaches paddle control, ball
collision, data-driven level layouts, power-ups, lives, scoring, and level flow.

## Controls

- Move paddle: keyboard left and right input.
- Launch ball or confirm menu action: keyboard confirm input.
- Pause: keyboard pause input.
- Restart: keyboard restart input.

## Core Systems

- Game loop: paddle movement, ball movement, collisions, and level state.
- Input: paddle control, launch, menu navigation, pause, and restart.
- Movement: horizontal paddle movement clamped to the playfield.
- Collision: ball-to-wall, ball-to-paddle, and ball-to-brick collision.
- Scoring: points awarded for brick clears and useful power-up interactions.
- UI: title flow, score/lives HUD, pause menu, level-clear summary, game over,
  and victory screen.

## Implementation Notes

Breakout should prove that simple level data can drive multiple layouts without
building an editor yet. Power-ups should add variety while keeping the first
playable version small and readable.

## Next Improvements

- Add a playable Godot version.
- Define the first level data format.
- Implement the first set of power-ups.
