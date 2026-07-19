# Contributing

This repo is meant for learning through small, playable examples.

## Working Style

- Keep pull requests focused on one game or one shared system.
- Update the relevant game README when behavior changes.
- Prefer simple Godot scenes, nodes, signals, and resources before adding
  generalized frameworks.
- Include screenshots or short notes for visible gameplay changes.

## Definition Of Done

- The demo runs locally.
- Controls and known limitations are documented.
- Menu, HUD, pause, and restart flows are documented when they exist.
- Any reusable logic has focused tests where practical.
- The code stays small enough for another developer to follow.

## Naming

- Use lowercase folder names with hyphens for games.
- Name shared helpers after behavior, not the first game that needed them.
- Keep experimental online work under `experiments/online` until it is ready to
  become part of a game.
