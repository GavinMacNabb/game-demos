# Pong Project Requirements

## Goal And Learning Outcomes

Build a small, complete Pong demo that establishes the repo's baseline approach
to game flow, input, scoring, menus, and replayable local play.

The project should teach:

- How to structure a simple real-time 2D loop.
- How to separate match state from menu and pause state.
- How to support both local two-player and one-player-versus-AI play.
- How to build a clear title, settings, pause, win, rematch, and restart flow.
- How to document focused scope without over-generalizing shared systems too
  early.

## Player Experience And Core Loop

The player starts from a title screen, chooses match settings, selects local
two-player or one-player-versus-AI, and plays a short match. During play, each
side controls one paddle, rallies the ball, and scores when the opponent misses.
The match ends when one side reaches the configured score limit.

The intended feel is readable and UI-forward: a player should always understand
the current mode, score, pause state, winner, and available next action.

## Style And Presentation

- Visual direction: retro vector.
- Layout: fixed 16:9 centered arena.
- Palette: black background, white paddles, white ball, white text, and cyan
  accents for focus states and UI highlights.
- Feedback: subtle hit flashes, score pulse, serve or reset feedback, and
  restrained score impact.
- Audio: not required for v1.

The presentation should support clarity before spectacle. Effects should make
hits, scores, focus, and state changes easier to read without distracting from
the rally.

## Controls

- Left paddle: `W` and `S`.
- Right paddle: `ArrowUp` and `ArrowDown` in local two-player mode.
- Confirm menu action: keyboard confirm input.
- Navigate menus: keyboard directional input.
- Pause or resume match: keyboard pause input.
- Restart match: keyboard restart input.

Exact input action names should be chosen during implementation and documented
in the README once the playable version exists.

## Menu And UI Flow

- Title screen:
  - Shows the game title.
  - Offers start, settings, and quit/back actions where platform-appropriate.
  - Preserves clear keyboard focus on the active option.
- Settings screen:
  - Allows the player to choose local two-player or one-player-versus-AI.
  - Allows the player to choose score limit `3`, `5`, or `10`.
  - Defaults to local two-player and score limit `5`.
  - Does not expose ball speed, paddle size, AI difficulty, field size, or
    detailed accessibility settings in v1.
  - Allows the player to return to the title screen without starting.
- Match start:
  - Resets score, ball state, paddle state, and pause state.
  - Shows the current match mode and score limit before or at match start.
- HUD:
  - Shows both scores.
  - Shows match mode or enough context to distinguish AI mode from local mode.
- Pause flow:
  - Freezes gameplay state.
  - Shows resume, restart, settings/title, and quit/back actions.
  - Restores focus predictably when opened.
- Win screen:
  - Shows the winning side.
  - Offers rematch, settings, and title actions.
  - Rematch uses the current settings.

## Core Systems

- Game loop: fixed-step movement and collision resolution.
- Input: menu navigation, paddle control, pause, restart, and confirm/cancel
  actions.
- Movement: paddle movement constrained to the playfield.
- Gameplay feel: accessible arcade tuning with readable speed, forgiving paddle
  sizes, and gradual rally intensity.
- Collision: ball bounces off top and bottom walls and both paddles.
- Paddle bounces: where the ball hits the paddle controls the outgoing bounce
  angle.
- Scoring: a point is awarded when the ball exits past a paddle.
- Serve flow: after each point, the side that lost the point serves next.
- AI: one-player mode includes a single built-in adaptive right-side AI paddle.
  The AI uses visible limits rather than perfect tracking, such as capped paddle
  speed, reaction delay, prediction error, and rally-based tightening.
- State flow: title, settings, playing, paused, point reset, and match complete
  states are explicit and easy to reason about.

## V1 Feature Requirements

- Playable local two-player match.
- Playable one-player-versus-AI match.
- Configurable score limit from the settings flow, limited to `3`, `5`, and
  `10`.
- Default match setup is local two-player, race to `5`.
- Ball reset after each point.
- Loser serves after each point.
- Position-based paddle bounce angles.
- Single adaptive AI opponent with no exposed AI difficulty setting.
- Match win state when a player reaches the score limit.
- Pause, resume, restart, rematch, and return-to-title flows.
- Score HUD visible during play.
- Keyboard-driven menu focus states.
- Retro vector style with monochrome-plus-cyan presentation.

## Out Of Scope

- Online multiplayer.
- Controller remapping UI.
- User-selectable AI difficulty levels.
- Audio implementation.
- Power-ups, special paddles, or multiple arenas.
- Persistent profiles or long-term statistics.
- Exposed ball speed, paddle size, field size, or serve behavior settings.
- Detailed accessibility settings.
- Shared UI framework extraction before another game needs it.

## Expansion Hooks

- AI opponent: add difficulty presets after the adaptive baseline is readable.
- Local multiplayer: add controller support and player join flow later.
- Hosted multiplayer: use Pong as the simplest future real-time sync test after
  networking experiments exist.

## Acceptance Criteria

- A player can complete a local two-player match from title screen to win screen.
- A player can complete a one-player-versus-AI match from title screen to win
  screen.
- The settings screen defaults to local two-player and score limit `5`.
- The player can choose score limit `3`, `5`, or `10`.
- The player can choose local two-player or one-player-versus-AI.
- The settings screen does not expose AI difficulty, ball speed, paddle size,
  field size, or serve behavior.
- Ball bounce angle changes based on where it strikes the paddle.
- After a point, the side that lost the point serves next.
- AI mode is playable without exposing an AI difficulty setting.
- The game remains readable in the monochrome-plus-cyan retro vector style.
- V1 does not require audio.
- Score, match state, pause state, and winner are always visible or obvious.
- Pause freezes ball and paddle movement until resumed.
- Rematch starts a clean match using the same settings.
- Restart starts a clean match without requiring a full app reload.
- Keyboard focus is visible on every menu screen.
- Returning to the title screen leaves the game in a clean state.
