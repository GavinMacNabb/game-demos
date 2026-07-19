# Asteroids

## Goal

Build the second demo after Pong to practice vector movement, projectiles, and
entity lifecycle management.

## Controls

- Rotate: `ArrowLeft` and `ArrowRight`
- Thrust: `ArrowUp`
- Fire: `Space`
- Restart: `R`

## Core Systems

- Game loop: fixed-step simulation with Godot rendering.
- Input: keyboard state and fire cooldown.
- Movement: rotation, thrust, velocity, friction, and screen wrapping.
- Collision: ship, asteroid, and projectile circles.
- Scoring: points for destroyed asteroids and wave survival.
- UI: lives, score, wave counter, pause/settings flow, and restart summary.

## Implementation Notes

Asteroids should drive the first careful discussion about shared math helpers.
Do not extract a general entity system or UI framework until the implementation
proves what is actually duplicated.

## Next Improvements

- Add ship movement prototype.
- Add asteroid spawning and wrapping.
- Add projectile collision and asteroid splitting.
