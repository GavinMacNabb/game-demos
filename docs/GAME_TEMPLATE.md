# Game Template

Use this checklist when adding a new game under `games/{game-name}`.

## Required Files

- `README.md`: game overview, controls, learning goals, implementation notes.
- Source folder or entry point once the repo stack is chosen.
- Tests for reusable or rule-heavy logic when practical.

## README Outline

```md
# Game Name

## Goal

What the player does and what the demo teaches.

## Controls

Keyboard, mouse, controller, or touch controls.

## Core Systems

- Game loop:
- Input:
- Movement:
- Collision:
- Scoring or win state:

## Implementation Notes

Important design decisions and known tradeoffs.

## Next Improvements

Small follow-up tasks that keep the demo focused.
```

## Scope Rules

- A demo should be playable before it is polished.
- Prefer readable code over generalized engine code.
- Avoid adding shared abstractions until duplication is real.
- Keep online features out of the game until the online experiment supports the
  needed behavior.
