# Snake Project Requirements

## Goal And Learning Outcomes

Build a classic single-player Snake demo that focuses on deterministic grid
state, buffered input, scoring, restart flow, and simple high-score persistence.

The project should teach:

- How to run gameplay from fixed grid ticks.
- How to keep simulation state deterministic and easy to inspect.
- How to handle queued direction changes without allowing invalid reversals.
- How to spawn food on valid cells.
- How to persist and display a high score.

## Player Experience And Core Loop

The player starts a run, steers a snake around a bounded grid, eats food to grow
and score points, and avoids walls and the snake's own body. The run ends when
the snake hits a wall or itself. The result screen shows the final score and
updates the high score when the run beats the previous best.

## Controls

- Change direction with keyboard directional input.
- Confirm menu and result actions with keyboard confirm input.
- Pause or resume with keyboard pause input.
- Restart from gameplay or result screens with keyboard restart input.

Exact input action names should be chosen during implementation and documented
in the README once the playable version exists.

## Menu And UI Flow

- Title screen:
  - Shows current high score if one exists.
  - Offers start and quit/back actions where platform-appropriate.
  - Shows clear keyboard focus.
- Run start:
  - Resets snake position, direction, food, score, and pause state.
  - Uses the classic bounded-board rules.
- HUD:
  - Shows current score and high score.
- Pause flow:
  - Freezes grid ticks and input consumption.
  - Offers resume, restart, return to title, and quit/back actions.
- Game-over screen:
  - Shows final score.
  - Shows whether a new high score was reached.
  - Offers restart and title actions.

## Core Systems

- Game loop: timer-driven grid ticks update the snake one cell at a time.
- Input: direction input is buffered between ticks and applied safely.
- Movement: the snake moves on grid coordinates, not freeform pixels.
- Collision: wall collision and self-collision end the run.
- Food spawning: food appears only on empty cells.
- Scoring: each food pickup increases score and snake length.
- Persistence: high score is stored locally and displayed on later sessions.
- State flow: title, playing, paused, game over, and restart states are explicit.

## V1 Feature Requirements

- Classic single-player score run.
- Bounded board where hitting a wall ends the run.
- Self-collision ends the run.
- Food spawning on valid empty cells.
- Snake growth after eating food.
- Current score HUD.
- Persistent high score display.
- Pause, resume, restart, return-to-title, and game-over flows.
- Deterministic tick-based movement.

## Out Of Scope

- Wraparound board mode.
- Local multiplayer.
- Obstacles, challenge levels, or campaigns.
- Daily seeds.
- Online leaderboards.
- Skins, themes, or unlocks.

## Expansion Hooks

- AI player: add pathfinding or survival bot experiments after the classic rules
  are stable.
- Local multiplayer: add versus snakes as a later grid-combat prototype.
- Hosted multiplayer: use deterministic tick synchronization later if networking
  experiments support it.

## Acceptance Criteria

- Starting a run creates a fresh snake, score, direction, and food position.
- The snake advances exactly one grid cell per gameplay tick.
- Direction input affects the next tick without allowing direct reversal into
  the snake's neck.
- Food never spawns inside the snake body.
- Eating food increases score and length.
- Hitting a wall opens the game-over screen.
- Hitting the snake body opens the game-over screen.
- The HUD shows current score and high score during play.
- A new high score persists after restarting the game.
- Pause freezes grid ticks until resumed.
- Restart starts a clean run without requiring an app reload.
