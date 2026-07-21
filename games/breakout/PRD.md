# Breakout Project Requirements

## Goal And Learning Outcomes

Build a small Breakout-style demo that extends the arcade foundation with
data-driven levels, brick clearing, lives, scoring, power-ups, and level
progression.

The project should teach:

- How to represent simple level layouts as data.
- How to instantiate bricks from level data.
- How to manage lives, score, active ball state, and level completion.
- How to sequence title, gameplay, pause, level-clear, game-over, and victory
  screens.
- How to introduce power-ups without turning the prototype into a large systems
  project.

## Player Experience And Core Loop

The player starts a run, controls a paddle, launches or redirects the ball, and
clears bricks from the current layout. Breaking bricks earns score and may drop
power-ups. Losing the ball costs a life. Clearing all breakable bricks advances
to a summary screen, then the next level. The run ends in victory after the last
level or game over after all lives are lost.

## Controls

- Move paddle left and right with keyboard movement input.
- Launch a waiting ball with keyboard confirm input.
- Confirm menu and summary actions with keyboard confirm input.
- Pause or resume with keyboard pause input.
- Restart from gameplay or result screens with keyboard restart input.

Exact input action names should be chosen during implementation and documented
in the README once the playable version exists.

## Menu And UI Flow

- Title screen:
  - Offers start and quit/back actions where platform-appropriate.
  - Shows clear focus for keyboard navigation.
- Run start:
  - Loads the first level from level data.
  - Resets score, lives, power-up state, and ball state.
- HUD:
  - Shows score, lives, current level, and active power-up state.
- Pause flow:
  - Freezes gameplay.
  - Offers resume, restart run, return to title, and quit/back actions.
- Level-clear summary:
  - Appears after all required bricks are cleared.
  - Shows level score, remaining lives, and total score.
  - Continues to the next level or victory screen.
- Game-over screen:
  - Appears when the player has no lives remaining.
  - Offers restart run and title actions.
- Victory screen:
  - Appears after the final level is cleared.
  - Shows final score and offers restart run and title actions.

## Core Systems

- Game loop: paddle movement, ball movement, collision checks, brick updates,
  power-up updates, and run state transitions.
- Level data: a small data format defines each level's brick layout and brick
  types.
- Input: paddle movement, launch, pause, confirm, cancel/back, and restart.
- Movement: paddle clamped to the playfield; ball movement remains readable and
  tunable.
- Collision: ball bounces off walls, paddle, and bricks; brick hits update
  score and clear state.
- Power-ups: several simple power-up types can drop from bricks and change play
  temporarily or immediately.
- Scoring and lives: score persists across levels; lives persist across levels
  until game over.

## V1 Feature Requirements

- At least two levels loaded from data.
- Paddle, ball, walls, and bricks.
- Waiting-ball launch state at the start of a life.
- Lives and game-over state.
- Score awarded for brick clearing.
- Several power-ups with clear pickup and effect feedback.
- Level-clear summary between levels.
- Victory state after the final level.
- Pause, resume, restart run, and return-to-title flows.

## Out Of Scope

- In-game level editor.
- Online leaderboards.
- Complex physics simulation.
- Dozens of brick and power-up types.
- Persistent campaign progress.
- Shared level tooling beyond what this game needs for v1.

## Expansion Hooks

- AI assist: suggest safe paddle movement or aim lines for practice.
- Local multiplayer: add alternating turns, co-op paddles, or score race modes.
- Hosted multiplayer: later support score races or daily challenge layouts after
  data and persistence patterns are stable.

## Acceptance Criteria

- Starting a run loads the first data-defined level.
- Clearing required bricks opens a level-clear summary screen.
- Continuing from the summary loads the next data-defined level.
- Clearing the final level opens a victory screen.
- Losing the ball removes one life and resets the ball for launch.
- Losing the final life opens a game-over screen.
- Score and lives are visible during play.
- At least two levels can be changed through data without changing gameplay
  code.
- Several power-ups can be collected and have visible effects.
- Pause freezes paddle, ball, brick, and power-up movement until resumed.
- Restart starts a clean run from level one.
