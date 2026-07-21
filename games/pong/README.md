# Pong

## Goal

Create the first playable demo and establish the basic Godot game loop, menu
flow, match settings, score HUD, pause flow, win flow, and simple AI opponent.

## Running

Open this folder as a Godot project and run `scenes/main.tscn`.

## Controls

- Left player: `W` and `S`
- Right player: `ArrowUp` and `ArrowDown`
- Serve or pause: `Space`
- Restart: `R`

In one-player mode, the right paddle is controlled by an adaptive AI opponent.

## Menu And UI Flow

- Title screen: start match, open settings, or quit.
- Settings: choose local two-player or one-player-versus-AI and score limit
  `3`, `5`, or `10`.
- HUD: current score, mode, score limit, and serve/pause prompt.
- Pause: resume, restart, open settings, or return to title.
- Win screen: rematch, open settings, or return to title.

## Core Systems

- Game loop: fixed-step update with Godot rendering.
- Input: keyboard state tracked per frame.
- Movement: vertical paddle movement clamped to the playfield.
- Collision: ball-to-wall and position-based ball-to-paddle collision.
- Scoring: first player to the configured score wins.
- Serve flow: the side that lost the point serves next.
- AI: single built-in adaptive opponent for one-player mode.
- UI: title screen, settings, score HUD, pause menu, win screen, and restart
  flow.

## Implementation Notes

Pong stays intentionally small: one scene with focused scripts for state,
rules, UI, and drawing. The visual style is a retro vector arena with white
play objects, cyan focus/feedback accents, and no audio requirement for v1.

## Code Responsibilities

The implementation is split by responsibility instead of putting all behavior in
one script:

- `pong_game.gd`: coordinates game state, menu signals, input events, and view
  updates.
- `pong_match_model.gd`: owns match rules, scoring, paddle movement, ball
  movement, serve flow, and AI movement.
- `pong_arena_view.gd`: draws the arena, paddles, ball, center line, and hit or
  score feedback.
- `pong_hud.gd`: owns score, mode, score-limit, and serve/pause text.
- `pong_menu.gd`: builds title, settings, pause, and win menus and exposes menu
  choices through signals.
- `pong_input_setup.gd`: registers keyboard actions used by the prototype.
- `pong_constants.gd`: centralizes arena sizes, tuning values, colors, sides,
  score limits, and state names.

This keeps each script focused on one reason to change: tuning rules, changing
visuals, changing menu layout, or changing orchestration can happen separately.

## Next Improvements

- Test inside the Godot editor and tune paddle speed, ball speed, and AI
  reaction values.
- Add lightweight screenshots or notes after the first editor run.
- Consider controller support only after keyboard play feels good.
