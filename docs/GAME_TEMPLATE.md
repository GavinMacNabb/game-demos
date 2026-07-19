# Game Template

Use this checklist when adding a new game under `games/{game-name}`.

## Required Files

- `README.md`: game overview, controls, learning goals, implementation notes.
- Godot scene, script, and resource files once the project conventions are set.
- Tests for reusable or rule-heavy logic when practical.

## README Outline

```md
# Game Name

## Goal

What the player does and what the demo teaches.

## Controls

Keyboard, mouse, controller, or touch controls.

## Menu And UI Flow

- Title or entry screen:
- HUD:
- Pause flow:
- Restart or game-over flow:
- Settings or difficulty options:
- Keyboard/controller focus behavior:

## Core Systems

- Game loop:
- Input:
- Movement:
- Collision:
- Scoring or win state:
- Godot systems:

## Implementation Notes

Important design decisions and known tradeoffs.

## Expansion Hooks

- AI opponent:
- Local multiplayer:
- Hosted multiplayer:

## Next Improvements

Small follow-up tasks that keep the demo focused.
```

## Scope Rules

- A demo should be playable before it is polished.
- Prefer readable code over generalized engine code.
- Avoid adding shared abstractions until duplication is real.
- Treat player-facing UI as part of the prototype, not as optional polish.
- Keep online features out of the game until the online experiment supports the
  needed behavior.
