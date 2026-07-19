# Game Ideas Catalog

This catalog is for choosing small Godot demos that teach different mechanics,
engine systems, UI patterns, and design decisions. Each demo should reach a
playable v1 in one to three days before any polish pass.

## Scoring

- Learning: how much distinct Godot and game-design value the demo teaches.
- UI: how much player-facing menu, HUD, flow, or interaction design it teaches.
- Complexity: implementation difficulty for a small prototype.
- Reuse: how much the demo can seed patterns for later games.

Scores use 1 as low and 5 as high. Effort is the expected v1 prototype size.
Each idea has a sequential `Number` for browsing and a stable slug-style `ID`
for references in future roadmaps or templates.

## Inspiration Notes

Some catalog entries are inspired by classic custom maps, party games, and PvP
modes. Entries use original project-safe names and focus on the underlying
mechanics, Godot learning value, UI flows, and prototype scope.

## Recommended First Wave

Start with arcade foundations because they build fast, expose core loops, and
create reusable UI patterns without heavy content production.

1. Pong: title screen, pause, score/win flow, local player setup.
2. Breakout: level select, lives/score HUD, restart and game-over flow.
3. Snake: deterministic grid ticks, difficulty selector, high-score display.
4. Asteroids: HUD, pause/settings, wave summary, projectile lifecycle.
5. Space Invaders: start screen, lives/score/wave UI, continue/retry flow.
6. Frogger or Bomberman-like: choose Frogger for tile timing and hazards, or
   Bomberman-like for local multiplayer setup and grid combat pressure.

## Catalog

### Pong

- Number: 001
- ID: game-pong
- Category: arcade sports.
- Core loop: move paddles, deflect the ball, score when the opponent misses.
- Godot concepts: `CharacterBody2D` or `Area2D`, fixed physics updates, input
  actions, signals for scoring, simple audio cues.
- Menu/UI focus: title screen, pause menu, score HUD, win screen, local player
  control setup.
- V1 features: two paddles, ball collision, score limit, pause, restart.
- Stretch features: AI paddle, ball speed curves, match settings, controller
  support.
- Expansion hooks: AI opponent; local two-player; hosted rooms for the simplest
  future real-time sync test.
- Effort: 1 day. Scores: Learning 4, UI 3, Complexity 1, Reuse 5.

### Breakout

- Number: 002
- ID: game-breakout
- Category: arcade action.
- Core loop: keep the ball alive, clear bricks, advance through layouts.
- Godot concepts: collision layers, `StaticBody2D` bricks, scene instancing,
  resources for level data, signals for brick destruction.
- Menu/UI focus: level select, lives and score HUD, game-over and next-level
  flows.
- V1 features: paddle, ball, bricks, lives, scoring, one or two levels.
- Stretch features: power-ups, brick types, editor-friendly level resources.
- Expansion hooks: AI paddle assist; local co-op paddle variants; hosted score
  races.
- Effort: 2 days. Scores: Learning 4, UI 4, Complexity 2, Reuse 4.

### Snake

- Number: 003
- ID: game-snake
- Category: grid arcade.
- Core loop: steer a growing snake, eat food, avoid walls and yourself.
- Godot concepts: grid coordinates, timer-driven updates, deterministic state,
  tile rendering, input buffering.
- Menu/UI focus: speed selector, restart flow, high score, readable grid HUD.
- V1 features: movement, food spawning, growth, collision, score, restart.
- Stretch features: wrap mode, obstacles, challenge boards, ghost replay.
- Expansion hooks: AI pathfinding bot; local versus snakes; hosted turn/tick
  synchronization.
- Effort: 1 day. Scores: Learning 4, UI 3, Complexity 2, Reuse 4.

### Asteroids

- Number: 004
- ID: game-asteroids
- Category: arcade shooter.
- Core loop: fly, shoot rocks, survive waves, manage momentum.
- Godot concepts: vector movement, rotation, screen wrapping, projectile
  pooling, `Area2D` collision, spawning.
- Menu/UI focus: lives, score, wave counter, pause settings, wave summary.
- V1 features: ship thrust, bullets, asteroids, splitting, scoring, restart.
- Stretch features: enemy saucer, shield, upgrades, object pooling helpers.
- Expansion hooks: AI enemies; local co-op ships; hosted authoritative movement
  experiment.
- Effort: 3 days. Scores: Learning 5, UI 3, Complexity 3, Reuse 5.

### Space Invaders

- Number: 005
- ID: game-space-invaders
- Category: fixed-screen shooter.
- Core loop: move, shoot invaders, dodge fire, survive advancing waves.
- Godot concepts: enemy formations, timers, projectile ownership, state
  machines, scene groups.
- Menu/UI focus: lives, score, wave label, continue/retry flow, difficulty
  selector.
- V1 features: player ship, invader grid, bullets, shields, wave clear.
- Stretch features: enemy variants, boss wave, bonus ship, adaptive speed.
- Expansion hooks: AI wave patterns; local alternating turns; hosted score race.
- Effort: 2 days. Scores: Learning 4, UI 4, Complexity 2, Reuse 4.

### Frogger

- Number: 006
- ID: game-frogger
- Category: arcade traversal.
- Core loop: cross hazard lanes, time movement, reach safe goals.
- Godot concepts: TileMap lanes, moving hazards, grid movement, collision
  areas, level composition.
- Menu/UI focus: lives, timer, goal indicators, level intro, retry flow.
- V1 features: player hops, traffic lanes, river logs, goals, lives.
- Stretch features: lane editor, bonus pickups, multi-stage maps.
- Expansion hooks: AI traffic patterns; local race mode; hosted asynchronous
  challenge boards.
- Effort: 2 days. Scores: Learning 4, UI 3, Complexity 2, Reuse 4.

### Bomberman-Like

- Number: 007
- ID: game-bomberman-like
- Category: grid action.
- Core loop: place bombs, destroy blocks, trap opponents, collect power-ups.
- Godot concepts: TileMap destruction, timed explosions, collision masks,
  spawned pickups, local input mapping.
- Menu/UI focus: local player join screen, round setup, timer, win panel.
- V1 features: grid arena, bombs, blast lines, breakable blocks, one opponent.
- Stretch features: power-ups, multiple maps, AI bot, four-player local mode.
- Expansion hooks: AI bot; strong local multiplayer; hosted real-time rooms
  after networking experiments mature.
- Effort: 3 days. Scores: Learning 5, UI 5, Complexity 4, Reuse 5.

### Ricochet Tank Maze

- Number: 008
- ID: game-ricochet-tank-maze
- Category: local party combat.
- Core loop: drive tanks through tight mazes, line up bouncing shots, and win
  short rounds by out-positioning opponents.
- Godot concepts: top-down vehicle input, ray/physics bounce previews,
  projectile reflection, procedural maze generation, round state, local input
  assignment.
- Menu/UI focus: local player join, arena select, round scoreboard, ammo or
  reload indicators, modifier toggles, instant rematch.
- V1 features: four-player local combat, random maze, bouncing shells, wall
  collision, round win condition, local restart.
- Stretch features: mines, moving walls, power-ups, party modifiers, online
  rooms.
- Expansion hooks: AI tanks can patrol and bank shots; local multiplayer is the
  main v1 value; hosted multiplayer can later test small deterministic arenas.
- Effort: 2 days. Scores: Learning 4, UI 4, Complexity 2, Reuse 4.

### Trail Trap Arena

- Number: 009
- ID: game-trail-trap-arena
- Category: local party arcade.
- Core loop: steer continuously, leave a dangerous trail, dodge gaps and hazards,
  and trap other players into crashing.
- Godot concepts: line/trail rendering, collision from drawn paths, continuous
  movement, round resets, player color ownership.
- Menu/UI focus: player join, color selection, round counter, ability cooldowns,
  winner banner, quick rematch.
- V1 features: four-player local mode, persistent trails, arena bounds,
  collisions, round scoring.
- Stretch features: abilities, trail gaps, teleporters, moving hazards, moving
  arenas, eight-player hosted matches.
- Expansion hooks: AI players can follow steering heuristics; local multiplayer
  scales naturally; hosted multiplayer becomes a later low-entity sync test.
- Effort: 1 day. Scores: Learning 4, UI 4, Complexity 2, Reuse 4.

### Sheep Escape

- Number: 010
- ID: game-sheep-escape
- Category: asymmetric chase game.
- Core loop: runners evade hunters, place temporary obstacles, rescue captured
  teammates, and survive until the timer ends.
- Godot concepts: fast movement, collision placement, team state, capture and
  rescue mechanics, ability cooldowns, compact arena layout.
- Menu/UI focus: team status, ability bar, round timer, capture markers,
  compact minimap.
- V1 features: one arena, runners, hunters, temporary walls, capture state,
  rescue action, timed win condition.
- Stretch features: parkour abilities, map editor, rotating hunter powers,
  party lobbies.
- Expansion hooks: AI hunters can pressure runners; local multiplayer is a
  strong fit; hosted party lobbies can reuse team and rescue state.
- Effort: 3 days. Scores: Learning 4, UI 3, Complexity 3, Reuse 4.

### Knockback Wizards

- Number: 011
- ID: game-knockback-wizards
- Category: physics arena combat.
- Core loop: cast spells, build knockback damage, and push opponents out of a
  shrinking or hazard-filled arena.
- Godot concepts: physics impulses, ability cooldowns, area effects,
  destructible obstacles, shrinking arena bounds, round state.
- Menu/UI focus: spell bar, cooldown indicators, damage meter, round scoreboard,
  local player join.
- V1 features: four spells, one arena, knockback damage, four-player local
  matches, round scoring.
- Stretch features: spell drafting, terrain destruction, teams, custom loadouts,
  hosted competitive play.
- Expansion hooks: AI duelists can test spell pressure; local multiplayer is
  excellent; hosted play can later validate ability authority.
- Effort: 2 days. Scores: Learning 4, UI 3, Complexity 3, Reuse 5.

### Party Map Collection

- Number: 012
- ID: game-party-map-collection
- Category: multiplayer minigame compilation.
- Core loop: rotate through short games, reuse one player controller, score each
  round, and crown a final winner.
- Godot concepts: scene switching, shared player controller, round manager,
  scoring framework, game voting, reusable UI overlays.
- Menu/UI focus: lobby, game voting, instructions overlay, round scoreboard,
  final scoreboard.
- V1 features: four minigames, one shared character controller, score tracking,
  final results.
- Stretch features: community maps, modifiers, teams, tournament playlists,
  hosted party rooms.
- Expansion hooks: AI can fill empty player slots; local multiplayer is ideal;
  hosted party rooms become a later lobby and scene-sync exercise.
- Effort: advanced concept, with a 3-day slice possible. Scores: Learning 5,
  UI 5, Complexity 4, Reuse 5.

### Tetris-Like Falling Blocks

- Number: 013
- ID: game-tetris-like-falling-blocks
- Category: grid puzzle.
- Core loop: rotate and place falling pieces, clear lines, survive speedups.
- Godot concepts: grid state, rotation rules, timers, input repeat, preview
  pieces, deterministic scoring.
- Menu/UI focus: next-piece panel, hold panel, level/speed display, pause.
- V1 features: seven pieces, line clears, gravity, score, game over.
- Stretch features: ghost piece, hold piece, marathon/sprint modes.
- Expansion hooks: AI placement bot; local battle garbage; hosted async score
  ladders.
- Effort: 3 days. Scores: Learning 5, UI 5, Complexity 4, Reuse 4.

### Sokoban

- Number: 014
- ID: game-sokoban
- Category: grid puzzle.
- Core loop: push boxes onto goals without trapping them.
- Godot concepts: TileMap, undo stack, level resources, grid collision,
  puzzle-state validation.
- Menu/UI focus: level select, move counter, undo/restart controls, completion
  panel.
- V1 features: player, crates, goals, walls, reset, three levels.
- Stretch features: undo history, level packs, editor import, hints.
- Expansion hooks: AI solver; local co-op puzzles; hosted level sharing later.
- Effort: 2 days. Scores: Learning 4, UI 4, Complexity 2, Reuse 4.

### Minesweeper

- Number: 015
- ID: game-minesweeper
- Category: logic puzzle.
- Core loop: reveal cells, infer mine locations, flag risks.
- Godot concepts: procedural board generation, flood fill, custom controls,
  mouse input, game-state transitions.
- Menu/UI focus: board-size selector, timer, flag counter, win/loss reveal.
- V1 features: generated board, reveal, flag, flood open, timer.
- Stretch features: first-click safety, difficulty presets, daily seed.
- Expansion hooks: AI solver; local race mode; hosted daily board leaderboard.
- Effort: 2 days. Scores: Learning 4, UI 5, Complexity 2, Reuse 3.

### Match-3

- Number: 016
- ID: game-match-3
- Category: puzzle.
- Core loop: swap tiles, make matches, clear goals, chain reactions.
- Godot concepts: tweening, grid scans, cascades, resources for tile types,
  animation sequencing.
- Menu/UI focus: move counter, target panel, level goals, completion summary.
- V1 features: swap, detect matches, refill board, score, move limit.
- Stretch features: special tiles, blockers, level goals, combo feedback.
- Expansion hooks: AI move suggestions; local score duel; hosted daily puzzle.
- Effort: 3 days. Scores: Learning 5, UI 5, Complexity 4, Reuse 4.

### Pac-Maze Chase

- Number: 017
- ID: game-pac-maze-chase
- Category: maze action.
- Core loop: collect pellets, avoid enemies, use power states.
- Godot concepts: TileMap navigation, enemy state machines, pathfinding,
  animation states, pickups.
- Menu/UI focus: lives, pellet count, ready/countdown state, level clear.
- V1 features: maze, pellets, player movement, one or two enemies, power item.
- Stretch features: enemy personalities, fruit bonus, multiple mazes.
- Expansion hooks: AI enemy focus; local co-op or versus ghost; hosted score
  boards.
- Effort: 3 days. Scores: Learning 5, UI 4, Complexity 4, Reuse 5.

### Checkers

- Number: 018
- ID: game-checkers
- Category: board game.
- Core loop: move diagonally, capture pieces, promote kings, win by elimination.
- Godot concepts: board coordinates, turn state, legal move generation, drag
  and click input, rule validation.
- Menu/UI focus: turn indicator, selected-piece highlights, legal-move hints,
  end screen.
- V1 features: full rules, local two-player, captures, kings, restart.
- Stretch features: AI opponent, move history, undo, rule variants.
- Expansion hooks: AI minimax; local hot-seat; hosted turn-based multiplayer.
- Effort: 2 days. Scores: Learning 4, UI 5, Complexity 3, Reuse 5.

### Chess-Lite

- Number: 019
- ID: game-chess-lite
- Category: board tactics.
- Core loop: move asymmetric pieces, threaten objectives, checkmate or capture.
- Godot concepts: rule-heavy board logic, selection states, reusable board UI,
  move notation, game-state validation.
- Menu/UI focus: legal move overlay, captured pieces, turn controls, resign and
  restart dialogs.
- V1 features: reduced board or reduced piece set, legal moves, win condition.
- Stretch features: full chess, AI, timers, move list.
- Expansion hooks: AI search; local hot-seat; hosted turn-based rooms.
- Effort: 3 days. Scores: Learning 5, UI 5, Complexity 5, Reuse 5.

### Grid Tactics Duel

- Number: 020
- ID: game-grid-tactics-duel
- Category: tactics.
- Core loop: move units, choose actions, manage range and turn order.
- Godot concepts: grid pathfinding, command pattern, unit resources, turn queue,
  combat previews.
- Menu/UI focus: action menu, unit cards, range overlays, turn order display.
- V1 features: two units per side, movement, attack, health, win condition.
- Stretch features: abilities, terrain, AI planner, scenario data.
- Expansion hooks: strong AI opponent; local hot-seat; hosted async turns.
- Effort: 3 days. Scores: Learning 5, UI 5, Complexity 5, Reuse 5.

### Compact Tactics Campaign

- Number: 021
- ID: game-compact-tactics-campaign
- Category: turn-based army tactics.
- Core loop: command a small army, capture properties or control points, manage
  unit matchups, and win compact scenario battles.
- Godot concepts: grid pathfinding, terrain costs, unit resources, capture
  progress, production or reinforcement rules, deterministic turn resolution.
- Menu/UI focus: unit command menu, terrain tooltip, capture progress, army
  overview, turn summary, async-friendly move history.
- V1 features: two armies, three unit types, movement and attacks, one capture
  point, income, win condition.
- Stretch features: campaign map, customizable armies, fog of war, AI commander,
  asynchronous hosted matches.
- Expansion hooks: AI can evaluate captures and trades; local hot-seat works for
  v1; hosted play can later use turn submission instead of real-time sync.
- Effort: 3 days. Scores: Learning 5, UI 5, Complexity 5, Reuse 5.

### Squad Attrition

- Number: 022
- ID: game-squad-attrition
- Category: tactical battlefield survival.
- Core loop: position soldiers, survive unpredictable attacks, preserve
  experienced units, and carry injuries or promotions between fights.
- Godot concepts: tactical AI, cover zones, morale, procedural events,
  persistent unit data, experience progression.
- Menu/UI focus: squad roster, orders panel, battlefield reports, morale display,
  casualty history.
- V1 features: six soldiers, one battlefield, enemy waves, cover, basic
  experience, survival result.
- Stretch features: officers, vehicles, weather, injuries, campaign continuity.
- Expansion hooks: AI commander assistance can suggest orders; local
  pass-and-play is viable; hosted daily battlefield seeds can compare outcomes.
- Effort: advanced concept, with a 3-day slice possible. Scores: Learning 5,
  UI 4, Complexity 5, Reuse 5.

### Trench Commander

- Number: 023
- ID: game-trench-commander
- Category: lane-based tactical strategy.
- Core loop: deploy squads, maintain morale, spend command abilities, and push
  an evolving frontline through capture points.
- Godot concepts: lane movement, cover, morale simulation, reinforcement timing,
  command abilities, capture-point pressure.
- Menu/UI focus: deployment bar, morale display, battlefield overview, command
  ability buttons, frontline status.
- V1 features: one battlefield, four unit types, morale, reinforcements, capture
  points.
- Stretch features: artillery, weather, campaign map, persistent companies,
  hosted asynchronous battles.
- Expansion hooks: tactical AI can plan pushes; local versus works with one
  screen; hosted async battles can submit deployments and resolve ticks.
- Effort: 3 days. Scores: Learning 5, UI 4, Complexity 4, Reuse 5.

### Planet Swarm

- Number: 024
- ID: game-planet-swarm
- Category: minimalist real-time strategy.
- Core loop: transfer fleets between planets, capture neutral nodes, and
  overwhelm opponents through timing and map control.
- Godot concepts: graph systems, unit aggregation, simple AI, procedural maps,
  selection lines, team ownership.
- Menu/UI focus: planet values, fleet lines, match overview, compact scoreboard,
  speed controls.
- V1 features: random maps, two players, neutral planets, AI opponent, capture
  win condition.
- Stretch features: teams, special planets, fog of war, map editor, hosted quick
  matches.
- Expansion hooks: strong AI experimentation; local multiplayer can share a map;
  hosted play can later sync low-bandwidth commands.
- Effort: 2 days. Scores: Learning 4, UI 3, Complexity 2, Reuse 4.

### Card Battler

- Number: 025
- ID: game-card-battler
- Category: strategy cards.
- Core loop: draw cards, spend energy, play effects, defeat an enemy.
- Godot concepts: resources for cards, event resolution, hand layout, drag/drop
  targets, turn state.
- Menu/UI focus: hand UI, card detail states, enemy intent, deck and discard
  views.
- V1 features: small deck, energy, attack/block cards, one enemy, turn flow.
- Stretch features: deckbuilding rewards, status effects, multiple enemies.
- Expansion hooks: AI enemy intents; local draft duel; hosted turn-based play.
- Effort: 3 days. Scores: Learning 5, UI 5, Complexity 4, Reuse 5.

### Flappy Bird-Like

- Number: 026
- ID: game-flappy-bird-like
- Category: one-button arcade.
- Core loop: tap to flap, pass obstacles, survive as long as possible.
- Godot concepts: simple physics, obstacle spawning, parallax, score triggers,
  restart states.
- Menu/UI focus: one-button start, score popup, best score, instant retry.
- V1 features: flap, gravity, pipes, score, collision, restart.
- Stretch features: medals, skins, daily seed, difficulty ramp.
- Expansion hooks: AI autopilot; local pass-and-play; hosted leaderboard.
- Effort: 1 day. Scores: Learning 3, UI 3, Complexity 1, Reuse 3.

### Side-Scrolling Platformer

- Number: 027
- ID: game-side-scrolling-platformer
- Category: platform action.
- Core loop: run, jump, avoid hazards, reach the exit.
- Godot concepts: `CharacterBody2D`, TileMap collisions, coyote time, camera
  follow, checkpoints.
- Menu/UI focus: level select, checkpoint messages, lives/hearts HUD, pause.
- V1 features: movement, jump tuning, hazards, pickups, one level.
- Stretch features: enemies, moving platforms, wall jump, collectibles.
- Expansion hooks: AI enemies; local co-op; hosted race ghosts.
- Effort: 3 days. Scores: Learning 5, UI 4, Complexity 4, Reuse 5.

### Guide And Traverse

- Number: 028
- ID: game-guide-and-traverse
- Category: co-op platform puzzle.
- Core loop: players cross obstacle courses while a rotating guide role places
  objects, triggers tools, or creates paths that help the team finish.
- Godot concepts: platform movement, role rotation, placeable helper objects,
  physics props, checkpoint state, level data, editor-friendly course pieces.
- Menu/UI focus: role assignment, guide tool palette, checkpoint tracker, role
  timer, course timer, player status, level select.
- V1 features: two traversing players, rotating guide role, five helper objects,
  one obstacle course, checkpoints, finish state.
- Stretch features: level editor, community-style course browser, rotating
  guide turns, sabotage mode, rotating hazards, more tools, hosted co-op rooms.
- Expansion hooks: AI can fill a guide or runner role for testing; local co-op
  is the natural first version; hosted play later needs synchronized props and
  checkpoints.
- Effort: 3 days. Scores: Learning 5, UI 5, Complexity 4, Reuse 5.

### Platform Circuit

- Number: 029
- ID: game-platform-circuit
- Category: competitive platform racing.
- Core loop: race through obstacle courses, use temporary items, hit
  checkpoints, and improve times across short courses.
- Godot concepts: character controllers, checkpoints, ghosts, item pickups,
  course data, level editor foundations.
- Menu/UI focus: race positions, timer, item slot, course browser, results
  screen.
- V1 features: two short courses, local racing, checkpoints, basic items, best
  time tracking.
- Stretch features: level editor, online rankings, character abilities, ghost
  sharing, hosted custom-course service.
- Expansion hooks: racing AI can fill lanes; local four-player mode is natural;
  hosted play can start with ghost sharing before real-time races.
- Effort: 3 days. Scores: Learning 5, UI 4, Complexity 4, Reuse 5.

### Top-Down Arena

- Number: 030
- ID: game-top-down-arena
- Category: action combat.
- Core loop: move, aim, attack enemies, survive waves and collect pickups.
- Godot concepts: twin-stick input, enemy spawning, steering, health systems,
  hit feedback.
- Menu/UI focus: health, wave timer, upgrade choices, pause/settings.
- V1 features: player, enemies, projectiles, health, pickups, waves.
- Stretch features: ability upgrades, enemy types, controller aiming.
- Expansion hooks: AI enemies; local co-op; hosted co-op after net prototypes.
- Effort: 3 days. Scores: Learning 5, UI 4, Complexity 4, Reuse 5.

### Co-Op Arena Survival

- Number: 031
- ID: game-co-op-arena-survival
- Category: co-op arena survival.
- Core loop: survive enemy waves with teammates, collect drops, place traps, and
  build toward stronger weapon, trap, hero, and character combinations.
- Godot concepts: enemy waves, co-op input assignment, weapon data resources,
  hero abilities, trap placement, pickup spawning, revives, upgrade choices,
  camera framing for multiple players.
- Menu/UI focus: local player join, character select, shared wave HUD, weapon
  slots, trap inventory, revive state, between-wave upgrade choices, results
  screen.
- V1 features: one to four local players, one arena, enemy waves, three heroes,
  two weapons, one trap type, pickups, revives, wave clear state.
- Stretch features: roguelite builds, character classes, boss waves, deployable
  defenses, procedural arenas, hosted co-op rooms.
- Expansion hooks: AI enemies are core; local co-op is a strong early target;
  hosted co-op can reuse wave and authority lessons later.
- Effort: 3 days. Scores: Learning 5, UI 5, Complexity 4, Reuse 5.

### Last Night Defence

- Number: 032
- ID: game-last-night-defence
- Category: survival management.
- Core loop: assign survivors to scavenge during the day, spend supplies on
  repairs, and defend a barricade through night attacks.
- Godot concepts: time phases, task allocation, inventory, defensive shooting,
  survivor traits, event resolution.
- Menu/UI focus: scavenging assignments, survivor roster, barricade status,
  clock, night combat HUD.
- V1 features: one location, three survivors, scavenging choices, barricade
  repairs, night attacks.
- Stretch features: survivor traits, multiple locations, story events,
  migration, daily challenge scenarios.
- Expansion hooks: AI survivor recommendations can guide assignments; local
  shared decisions work well; hosted daily scenarios can compare survival
  outcomes.
- Effort: 3 days. Scores: Learning 5, UI 5, Complexity 4, Reuse 5.

### Destructible Arena Shooter

- Number: 033
- ID: game-destructible-arena-shooter
- Category: physics arena shooter.
- Core loop: use fast jet movement, tunnel through terrain, collect weapons, and
  win short real-time rounds through positioning and loadout choices.
- Godot concepts: fast character movement, projectile weapons, jet movement,
  destructible TileMap or terrain masks, physics impulses, weapon resources,
  terrain regeneration, round timers.
- Menu/UI focus: loadout select, ammo and health HUD, terrain damage feedback,
  round scoreboard, respawn or spectate panel.
- V1 features: two players or player plus bot, one arena, two weapons,
  destructible cover, jet movement, health, round win state.
- Stretch features: real-time tunneling, more weapons, grappling hooks,
  generated terrain, team rounds, hosted deathmatch.
- Expansion hooks: AI bots can test movement and weapon pressure; local versus
  validates controls; hosted multiplayer needs authoritative projectile and
  terrain state.
- Effort: 3 days. Scores: Learning 5, UI 4, Complexity 5, Reuse 5.

### Bubble Evolution

- Number: 034
- ID: game-bubble-evolution
- Category: exploratory twin-stick shooter.
- Core loop: clear connected arenas, collect energy, evolve a modular vehicle,
  and choose physical upgrades that change movement and weapons.
- Godot concepts: room graphs, procedural upgrades, twin-stick controls,
  modular sprites, enemy states, boss gates.
- Menu/UI focus: evolution tree, room map, health and energy display, upgrade
  comparison.
- V1 features: ten rooms, five upgrades, three enemy types, one boss, evolution
  choice flow.
- Stretch features: branching evolutions, procedural worlds, co-op, rival
  organisms.
- Expansion hooks: AI drone companion can support combat; local co-op can share
  rooms; hosted expeditions are a later advanced direction.
- Effort: 3 days. Scores: Learning 5, UI 4, Complexity 3, Reuse 5.

### Zelda-Like Room

- Number: 035
- ID: game-zelda-like-room
- Category: top-down adventure.
- Core loop: explore a room, fight enemies, use keys or switches, exit.
- Godot concepts: room scenes, transitions, interaction areas, simple inventory,
  enemy state machines.
- Menu/UI focus: hearts HUD, key/item indicators, interaction prompts, pause.
- V1 features: one room, sword attack, locked door, switch, enemy.
- Stretch features: room chain, item pickup, dialogue, mini-map.
- Expansion hooks: AI enemies; local co-op; hosted shared room experiment.
- Effort: 3 days. Scores: Learning 5, UI 5, Complexity 4, Reuse 5.

### Lunar Lander

- Number: 036
- ID: game-lunar-lander
- Category: physics arcade.
- Core loop: control thrust, manage fuel, land softly on a target.
- Godot concepts: physics tuning, velocity UI, gravity, collision impact checks,
  camera framing.
- Menu/UI focus: fuel gauge, velocity readout, landing result panel, retry.
- V1 features: lander, thrust, fuel, landing pads, crash/success state.
- Stretch features: terrain, wind, mission targets, replay ghost.
- Expansion hooks: AI landing autopilot; local score challenge; hosted daily
  landing seed.
- Effort: 2 days. Scores: Learning 4, UI 4, Complexity 2, Reuse 3.

### Deep Drill Mining

- Number: 037
- ID: game-deep-drill-mining
- Category: mining and upgrade loop.
- Core loop: enter an asteroid or cave, dig downward, collect resources, manage
  cargo and fuel, extract before collapse, and return to base for upgrades.
- Godot concepts: destructible tile layers, resource drops, inventory capacity,
  upgrade data, fuel/heat timers, cave-in events, depth-based spawning, camera
  follow.
- Menu/UI focus: cargo and fuel HUD, depth meter, upgrade shop, resource summary,
  scanner, extraction warning, repair/refuel prompts.
- V1 features: diggable terrain, three ores, cargo limit, fuel limit, base shop,
  drill/cargo/fuel upgrades, sell-and-return loop.
- Stretch features: co-op mining, unstable caves, monsters, abandoned
  facilities, extraction events, shared station, procedural strata.
- Expansion hooks: AI monsters pressure routes; local co-op can split digging
  and hauling; hosted co-op needs shared terrain and inventory authority.
- Effort: 3 days. Scores: Learning 5, UI 5, Complexity 4, Reuse 5.

### Pinball Toy

- Number: 038
- ID: game-pinball-toy
- Category: physics toy.
- Core loop: launch a ball, use flippers, hit targets, chase score.
- Godot concepts: rigid bodies, joints or flipper motion, collision impulses,
  sound feedback, camera bounds.
- Menu/UI focus: score display, ball count, launch prompt, game-over screen.
- V1 features: table, ball launcher, two flippers, bumpers, score zones.
- Stretch features: missions, multiball, ramps, table events.
- Expansion hooks: AI is limited; local alternating turns; hosted leaderboards.
- Effort: 3 days. Scores: Learning 4, UI 3, Complexity 4, Reuse 3.

### Mini-Golf

- Number: 039
- ID: game-mini-golf
- Category: physics puzzle.
- Core loop: aim shots, manage power, finish holes in few strokes.
- Godot concepts: aiming controls, physics materials, level scenes, camera
  follow, stroke state.
- Menu/UI focus: power meter, stroke counter, hole select, scorecard.
- V1 features: ball, putter aim, obstacles, three holes, score.
- Stretch features: moving hazards, slopes, local turns, course editor.
- Expansion hooks: AI shot helper; local hot-seat; hosted async scorecards.
- Effort: 3 days. Scores: Learning 4, UI 5, Complexity 3, Reuse 4.

### Fishing Loop

- Number: 040
- ID: game-fishing-loop
- Category: timing and collection.
- Core loop: cast, wait, react to a bite, reel with timing, collect fish.
- Godot concepts: state machines, random tables, mini-game UI, inventory
  resources, save-friendly data.
- Menu/UI focus: collection book, inventory, timing meter, result screen.
- V1 features: cast, bite timing, reel challenge, fish table, collection.
- Stretch features: shop, bait, locations, quests.
- Expansion hooks: AI is limited; local fishing contest; hosted daily catches.
- Effort: 2 days. Scores: Learning 4, UI 5, Complexity 3, Reuse 4.

### Tiny City Sim

- Number: 041
- ID: game-tiny-city-sim
- Category: management simulation.
- Core loop: place buildings, generate resources, solve simple needs.
- Godot concepts: grid placement, data resources, simulation ticks, UI panels,
  save/load basics.
- Menu/UI focus: build menu, resource bar, building inspector, pause speed.
- V1 features: place roads/buildings, resource generation, simple costs.
- Stretch features: citizens, problems, upgrades, scenarios.
- Expansion hooks: AI advisors; local is limited; hosted shared challenge seed.
- Effort: 3 days. Scores: Learning 5, UI 5, Complexity 5, Reuse 5.

### Reclaim The City

- Number: 042
- ID: game-reclaim-the-city
- Category: turn-based survival management.
- Core loop: secure city blocks, assign survivors, gather supplies, manage
  threats, and slowly reclaim a city district.
- Godot concepts: TileMaps, turn resolution, character traits, event systems,
  resource pressure, district ownership.
- Menu/UI focus: city map, survivor roster, assignment panel, event log,
  resource summary.
- V1 features: twenty blocks, five survivors, three resources, threat pressure,
  secure/scavenge assignments.
- Stretch features: factions, diplomacy, fort construction, multiple endings,
  weekly city seeds.
- Expansion hooks: AI survivor advice can suggest assignments; local
  pass-and-play can share decisions; hosted seeds can compare city outcomes.
- Effort: advanced concept, with a 3-day slice possible. Scores: Learning 5,
  UI 5, Complexity 4, Reuse 5.

### Organic Asteroid Garden

- Number: 043
- ID: game-organic-asteroid-garden
- Category: ambient strategy simulation.
- Core loop: seed asteroids, grow organisms, customize traits, and spread
  through space ecosystems.
- Godot concepts: procedural growth, swarm movement, genetic statistics,
  simulation speed, population overlays.
- Menu/UI focus: organism inspector, trait controls, system map, population
  overlays, simulation speed controls.
- V1 features: five asteroids, growth cycles, movement, trait sliders, basic
  conflict.
- Stretch features: genetic specialization, ecosystems, weather, procedural
  campaigns, shared simulations.
- Expansion hooks: AI ecosystem director can create pressure; local play is
  limited; hosted shared simulations are a later persistent experiment.
- Effort: 3 days. Scores: Learning 5, UI 4, Complexity 4, Reuse 4.

### Tower Defense

- Number: 044
- ID: game-tower-defense
- Category: strategy defense.
- Core loop: place towers, stop waves, earn and spend resources.
- Godot concepts: path following, targeting, wave spawning, upgrade resources,
  projectile systems.
- Menu/UI focus: tower palette, tower inspector, wave preview, start-wave button.
- V1 features: path, enemies, two towers, currency, waves, lives.
- Stretch features: upgrades, tower types, status effects, map selection.
- Expansion hooks: AI path is deterministic; local co-op build; hosted co-op
  challenge later.
- Effort: 3 days. Scores: Learning 5, UI 5, Complexity 4, Reuse 5.

### Open-Field Tower Defense

- Number: 045
- ID: game-open-field-tower-defense
- Category: path-shaping tower defense.
- Core loop: place towers on an open field to create the enemy path, survive
  waves, and improve a build order across repeat attempts.
- Godot concepts: dynamic pathfinding, placement blockers, enemy path
  recalculation, tower targeting, wave data resources, roguelite upgrade data.
- Menu/UI focus: tower palette, placement preview, path validity feedback, wave
  preview, upgrade choices, daily map result screen.
- V1 features: open build grid, four tower types, path validation, enemy waves,
  lives, currency, one map.
- Stretch features: endless mode, challenge maps, tower combinations, roguelite
  tower upgrades, competitive daily maps, map seeds, challenge modifiers.
- Expansion hooks: AI can suggest or test paths; local co-op can share building
  control; hosted play can compare daily-map scores or race waves.
- Effort: 2 days. Scores: Learning 5, UI 5, Complexity 4, Reuse 5.

### Gem Fusion Defence

- Number: 046
- ID: game-gem-fusion-defence
- Category: modular tower defense.
- Core loop: combine gems with different properties, socket them into towers,
  and adapt builds to enemy waves.
- Godot concepts: item combination, data resources, status effects, procedural
  statistics, tower sockets, wave analysis.
- Menu/UI focus: gem inventory, fusion preview, tower sockets, wave analysis,
  upgrade inspector.
- V1 features: four gem types, fusion rules, socketed towers, six enemy types,
  wave survival.
- Stretch features: rare traits, skill tree, endless scaling, shared builds,
  hosted leaderboards.
- Expansion hooks: AI can recommend fusions; local challenge mode can compare
  builds; hosted play can share builds and leaderboard results.
- Effort: 3 days. Scores: Learning 5, UI 5, Complexity 4, Reuse 5.

### Liquid Corruption

- Number: 047
- ID: game-liquid-corruption
- Category: terrain-control strategy.
- Core loop: construct networks and weapons to contain a continuously spreading
  substance before it overwhelms the map.
- Godot concepts: grid simulation, flow fields, terrain height, network
  connectivity, energy distribution, simulation speed.
- Menu/UI focus: build palette, flow overlay, energy network, simulation speed,
  warning indicators.
- V1 features: one map, spreading corruption simulation, energy network, three
  defensive structures.
- Stretch features: terrain editing, procedural islands, multiple liquids,
  campaign maps.
- Expansion hooks: AI engineering assistant can suggest defenses; local score
  mode is viable; hosted challenge seeds can compare containment times.
- Effort: advanced concept, with a 3-day slice possible. Scores: Learning 5,
  UI 5, Complexity 5, Reuse 5.

### Competitive Lane Defense

- Number: 048
- ID: game-competitive-lane-defense
- Category: competitive tower defense.
- Core loop: build defenses in your lane, send enemies to pressure opponents,
  earn income, and outlast the other team through timing and economy choices.
- Godot concepts: parallel lane simulation, enemy wave queues, send economy,
  income scaling, tower placement, deterministic tick state, deck or loadout
  resources.
- Menu/UI focus: tower palette, enemy-send panel, income timer, opponent leak
  feed, wave preview, match results.
- V1 features: two lanes, five tower types, six sendable enemies, income ticks,
  lives, winner by leaks or survival.
- Stretch features: deckbuilding, shared lanes, team play, bosses, environmental
  modifiers, advanced send timing, hosted tournaments.
- Expansion hooks: AI can choose sends and tower placements; local versus can
  run side-by-side lanes; hosted multiplayer should use trusted economy and lane
  simulation.
- Effort: 3 days. Scores: Learning 5, UI 5, Complexity 5, Reuse 5.

### Castle Autowar

- Number: 049
- ID: game-castle-autowar
- Category: competitive auto-battler strategy.
- Core loop: construct unit-producing buildings, tune an economy, and watch
  autonomous armies clash against the enemy base.
- Godot concepts: unit spawning, navigation, targeting priorities, data-driven
  factions, income rounds, battle timeline.
- Menu/UI focus: construction panel, income display, unit statistics, battle
  timeline, faction summary.
- V1 features: two factions, eight buildings, automatic combat, income rounds,
  base health.
- Stretch features: spell casting, team matches, random factions, unit
  mutations, hosted ranked matches.
- Expansion hooks: AI opponents can choose builds; local versus works well;
  hosted play can sync build choices and deterministic battle state.
- Effort: 3 days. Scores: Learning 5, UI 4, Complexity 4, Reuse 5.

### Builders Vs Hunters

- Number: 050
- ID: game-builders-vs-hunters
- Category: asymmetric strategy defense.
- Core loop: builders directly control units, generate credits, place and
  repair walls, hide and fortify on a compact map, and protect a base while the
  hunter searches, breaks structures, earns credits from damage, and upgrades
  attack or health.
- Godot concepts: direct top-down unit control, destructible structures, build
  placement validation, upgrade resources, team ownership, visibility and search
  pressure, damage reward signals, small-map camera framing.
- Menu/UI focus: role select, builder build/repair/upgrade panel, hunter
  upgrade panel, team resource HUD, base and wall health feedback, match timer
  or sudden-death indicator, win/loss results.
- V1 features: one builder, one hunter, protected base, placeable wall tiles,
  basic towers, repair action, builder economy upgrade, hunter attack and health
  upgrades, hunter credits from structure damage, builder survival or hunter
  defeat win state, hunter base-destruction win state.
- Stretch features: multiple builders, towers, traps, tech trees, fog of war, AI
  hunter or builders, builder races, rescues, procedural hiding maps, hunter
  abilities, several hunter classes, destructible base modules, LAN or hosted
  asymmetric matches.
- Expansion hooks: AI hunter can target weak walls, base, or economy structures;
  local shared-screen or split-input builder/hunter play; LAN and hosted
  authoritative server experiments for economy, damage, and upgrades.
- Effort: 3 days. Scores: Learning 5, UI 5, Complexity 5, Reuse 5.

### Vampire Siege

- Number: 051
- ID: game-vampire-siege
- Category: asymmetric base defense.
- Core loop: survivors build fortified economies through the day while vampires
  hunt at night and grow stronger from pressure and kills.
- Godot concepts: day/night cycles, base construction, scaling characters, team
  conversion, economy systems, timed victory state.
- Menu/UI focus: build tree, daylight clock, survivor list, vampire ability
  panel, base alert indicators.
- V1 features: one map, survivor walls and towers, one vampire class, economy
  income, timed survival victory.
- Stretch features: corrupted survivors, multiple vampires, neutral monsters,
  weather, seasonal hosted servers.
- Expansion hooks: AI vampire can pressure weak bases; local or LAN matches fit
  the asymmetric loop; hosted play needs authoritative team conversion and
  economy state.
- Effort: advanced concept, with a 3-day slice possible. Scores: Learning 5,
  UI 5, Complexity 5, Reuse 5.

### Island Titan

- Number: 052
- ID: game-island-titan
- Category: asymmetric strategy survival.
- Core loop: specialized builder factions expand across islands, bridge resource
  routes, and survive while a titan destroys settlements and scales in power.
- Godot concepts: faction data, water navigation, construction grids, bridges,
  scaling boss abilities, alliance state.
- Menu/UI focus: faction build menus, island map, titan progression, alliance
  panel, settlement health.
- V1 features: two builder factions, one titan, bridges, towers, resource nodes,
  settlement destruction.
- Stretch features: boats, flying units, alliances, different titan forms,
  hosted multiplayer.
- Expansion hooks: AI-controlled factions can fill teams; local support is
  limited but useful for testing roles; hosted multiplayer is the long-term fit.
- Effort: advanced concept, with a 3-day slice possible. Scores: Learning 5,
  UI 5, Complexity 5, Reuse 5.

### Royal Capture Siege

- Number: 053
- ID: game-royal-capture-siege
- Category: class-based team objective.
- Core loop: compact 4v4 or 6v6 teams choose roles, gather resources, upgrade
  their base, defend their own royal objective, and steal the enemy objective
  while the carrier becomes progressively slower and more vulnerable.
- Godot concepts: team ownership, class ability resources, objective carrying
  state, movement modifiers, resource gathering, base upgrade state, spawn
  rooms, match flow, multiplayer-ready authority boundaries.
- Menu/UI focus: team and class select, respawn screen, role loadout panel,
  resource HUD, base upgrade menu, objective carrier indicator, capture
  progress, scoreboard, match results.
- V1 features: two teams, two direct-control classes, one resource node type,
  deposit zone, one base upgrade, stealable objective, carrier slow stacking,
  respawns, capture win condition.
- Stretch features: workers, more combat/support classes, gates and defenses,
  class upgrades, heavier objective tiers, multiple resources, compact
  battlefield layouts, base rooms, matchmaking lobby, AI bots, hosted PvP
  prototype.
- Expansion hooks: AI bots can fill combat or worker roles; local multiplayer
  can test class roles and objective carrying on one machine; hosted multiplayer
  is a strong later candidate because scoring, carrying, resources, upgrades,
  and respawns all need trusted server state.
- Effort: advanced concept, with a 3-day slice possible. Scores: Learning 5,
  UI 5, Complexity 5, Reuse 5.

### Missile Command-Like

- Number: 054
- ID: game-missile-command-like
- Category: arcade defense.
- Core loop: intercept incoming missiles before they hit cities.
- Godot concepts: pointer aiming, projectile trajectories, area explosions,
  target prioritization.
- Menu/UI focus: ammo indicators, city health, wave summary, continue flow.
- V1 features: incoming missiles, player shots, explosions, cities, score.
- Stretch features: enemy types, ammo bases, difficulty curves.
- Expansion hooks: AI threat patterns; local shared defense; hosted score race.
- Effort: 2 days. Scores: Learning 4, UI 3, Complexity 2, Reuse 4.

### Centipede-Like

- Number: 055
- ID: game-centipede-like
- Category: arcade shooter.
- Core loop: shoot segmented enemies while avoiding descending threats.
- Godot concepts: segmented entities, grid obstacles, enemy movement rules,
  collision groups.
- Menu/UI focus: lives, score, wave intro, enemy status indicators.
- V1 features: player zone, segmented enemy, mushrooms, bullets, scoring.
- Stretch features: spider/flea enemies, wave variants, power shots.
- Expansion hooks: AI enemy patterns; local score turns; hosted leaderboards.
- Effort: 3 days. Scores: Learning 4, UI 3, Complexity 3, Reuse 4.

### Rhythm Tapper

- Number: 056
- ID: game-rhythm-tapper
- Category: rhythm.
- Core loop: press inputs on beat, maintain combo, finish a song segment.
- Godot concepts: audio timing, input windows, timeline data, visual feedback,
  calibration.
- Menu/UI focus: song select, combo/rating HUD, timing feedback, results screen.
- V1 features: one track, notes, hit windows, combo, score, result grades.
- Stretch features: calibration menu, multiple lanes, difficulty charts.
- Expansion hooks: AI autoplay; local versus lanes; hosted leaderboard.
- Effort: 3 days. Scores: Learning 5, UI 5, Complexity 4, Reuse 4.

### Memory Cards

- Number: 057
- ID: game-memory-cards
- Category: casual puzzle.
- Core loop: flip cards, remember positions, match pairs quickly.
- Godot concepts: `Control` grid layout, animations, simple state locks,
  randomized board setup.
- Menu/UI focus: difficulty selector, move counter, timer, completion panel.
- V1 features: card grid, flip animation, match detection, timer, restart.
- Stretch features: themes, scoring stars, accessibility symbols.
- Expansion hooks: AI memory bot; local race or turns; hosted daily board.
- Effort: 1 day. Scores: Learning 3, UI 5, Complexity 1, Reuse 3.

### Simon Pattern

- Number: 058
- ID: game-simon-pattern
- Category: memory arcade.
- Core loop: watch a sequence, repeat it, survive longer patterns.
- Godot concepts: animation sequencing, audio cues, input gating, state machine.
- Menu/UI focus: start flow, sequence counter, fail feedback, high score.
- V1 features: four buttons, generated sequence, playback, input validation.
- Stretch features: speed ramp, custom sequences, accessibility labels.
- Expansion hooks: AI perfect player; local pass-and-play; hosted scoreboards.
- Effort: 1 day. Scores: Learning 3, UI 4, Complexity 1, Reuse 3.

### Word Grid

- Number: 059
- ID: game-word-grid
- Category: word puzzle.
- Core loop: find words in a grid under a timer or move limit.
- Godot concepts: grid input, dictionary loading, drag selection, text layout,
  validation.
- Menu/UI focus: word list, timer, selection feedback, results panel.
- V1 features: static word list, letter grid, selection, scoring, win state.
- Stretch features: generated boards, hints, daily seed.
- Expansion hooks: AI word finder; local race; hosted daily challenge.
- Effort: 2 days. Scores: Learning 4, UI 5, Complexity 3, Reuse 3.

### Roguelike Room Crawler

- Number: 060
- ID: game-roguelike-room-crawler
- Category: turn-based dungeon.
- Core loop: move on a grid, fight enemies, collect items, survive rooms.
- Godot concepts: turn scheduler, procedural rooms, TileMap, field of view,
  item resources.
- Menu/UI focus: log panel, inventory, health, equipment, inspect tooltip.
- V1 features: one floor, player, enemies, attacks, pickups, exit.
- Stretch features: procedural floor, status effects, equipment.
- Expansion hooks: AI enemies; local hot-seat variant; hosted daily seed.
- Effort: 3 days. Scores: Learning 5, UI 5, Complexity 5, Reuse 5.

### Stealth Patrol Maze

- Number: 061
- ID: game-stealth-patrol-maze
- Category: stealth puzzle.
- Core loop: move through patrol routes, avoid sight cones, reach objective.
- Godot concepts: line of sight, path points, detection states, nav regions,
  debug overlays.
- Menu/UI focus: alert meter, objective prompt, restart flow, tutorial overlay.
- V1 features: player, guards, patrols, sight cones, objective, fail state.
- Stretch features: distractions, hiding spots, noise, multiple routes.
- Expansion hooks: AI guard focus; local race is optional; hosted ghost routes.
- Effort: 3 days. Scores: Learning 5, UI 4, Complexity 4, Reuse 5.

### Racing Time Trial

- Number: 062
- ID: game-racing-time-trial
- Category: racing.
- Core loop: drive laps, hit checkpoints, improve time.
- Godot concepts: vehicle-feel tuning, path checkpoints, lap timing, camera
  smoothing, input curves.
- Menu/UI focus: lap timer, checkpoint prompts, results screen, track select.
- V1 features: top-down car, track, checkpoints, laps, best time.
- Stretch features: ghosts, drift scoring, local split-screen or shared screen.
- Expansion hooks: AI racer; local versus; hosted ghost leaderboard.
- Effort: 3 days. Scores: Learning 4, UI 4, Complexity 3, Reuse 4.

### Modular Battleships

- Number: 063
- ID: game-modular-battleships
- Category: lane-based vehicle combat.
- Core loop: pilot a 2D ship through lanes, earn credits, buy weapons and
  equipment, and pressure objectives through team fights.
- Godot concepts: ship movement, modular equipment slots, weapon resources,
  lane objectives, shop data, defensive towers, projectile ownership, team
  scoring.
- Menu/UI focus: ship loadout shop, equipment comparison, lane objective HUD,
  respawn panel, team score, match results.
- V1 features: one lane, three ship classes, credit income, eight equipment
  items, defensive towers, objective health, respawns.
- Stretch features: multiple lanes, ship classes, equipment trees, faction
  technology, neutral objectives, hosted team matches.
- Expansion hooks: AI ships can defend and push lanes; local versus can test
  loadouts; hosted play later needs trusted economy, projectile, and objective
  state.
- Effort: 3 days. Scores: Learning 5, UI 5, Complexity 5, Reuse 5.

### Marble Maze

- Number: 064
- ID: game-marble-maze
- Category: physics dexterity.
- Core loop: tilt or steer a ball through a maze without falling.
- Godot concepts: physics bodies, camera framing, input smoothing, hazards,
  checkpoints.
- Menu/UI focus: level select, timer, checkpoint indicator, retry flow.
- V1 features: ball, maze, holes, goal, timer, restart.
- Stretch features: moving platforms, tilt controls, collectible stars.
- Expansion hooks: AI route planner; local race turns; hosted time trials.
- Effort: 2 days. Scores: Learning 4, UI 3, Complexity 3, Reuse 3.

### Physics Stacker

- Number: 065
- ID: game-physics-stacker
- Category: physics puzzle.
- Core loop: drop shapes, build a stable tower, meet height or balance goals.
- Godot concepts: rigid bodies, shape spawning, stability checks, camera bounds,
  procedural pieces.
- Menu/UI focus: piece preview, objective panel, stability warning, results.
- V1 features: shape drops, physics stack, height goal, fail condition.
- Stretch features: wind, limited pieces, challenge levels.
- Expansion hooks: AI placement helper; local alternating turns; hosted daily
  challenge.
- Effort: 2 days. Scores: Learning 4, UI 4, Complexity 3, Reuse 3.

### Conveyor Factory Puzzle

- Number: 066
- ID: game-conveyor-factory-puzzle
- Category: automation puzzle.
- Core loop: place conveyors and machines to route items to goals.
- Godot concepts: grid placement, tick simulation, item paths, resources for
  machines, editor-like UI.
- Menu/UI focus: build toolbar, machine inspector, play/pause/speed controls,
  goal checklist.
- V1 features: conveyors, item spawner, goal, rotate/remove, one puzzle.
- Stretch features: splitters, filters, level objectives, saveable layouts.
- Expansion hooks: AI solver; local co-build; hosted puzzle sharing later.
- Effort: 3 days. Scores: Learning 5, UI 5, Complexity 5, Reuse 5.

### Inventory Shop Demo

- Number: 067
- ID: game-inventory-shop-demo
- Category: economy and UI.
- Core loop: buy, sell, equip, and compare items under a simple budget.
- Godot concepts: data resources, drag/drop UI, item tooltips, signals, saveable
  state.
- Menu/UI focus: inventory grid, shop panel, item comparison, confirmation
  dialogs.
- V1 features: item list, currency, buy/sell, equip slot, item details.
- Stretch features: rarity, filters, sorting, loadout presets.
- Expansion hooks: AI vendor pricing; local is limited; hosted market is
  deferred.
- Effort: 2 days. Scores: Learning 4, UI 5, Complexity 3, Reuse 5.

### Dialogue Choice Scene

- Number: 068
- ID: game-dialogue-choice-scene
- Category: narrative interaction.
- Core loop: read dialogue, choose responses, branch to outcomes.
- Godot concepts: dialogue data, branching state, signals, typewriter effects,
  localization-friendly text layout.
- Menu/UI focus: dialogue box, choice buttons, history, readable focus states.
- V1 features: branching conversation, choices, character names, ending state.
- Stretch features: conditions, variables, portraits, save/load.
- Expansion hooks: AI is narrative only; local is limited; hosted shared story
  choices later.
- Effort: 2 days. Scores: Learning 4, UI 5, Complexity 2, Reuse 5.

### Cooking Order Dash

- Number: 069
- ID: game-cooking-order-dash
- Category: time-management.
- Core loop: read orders, prepare ingredients, deliver before timers expire.
- Godot concepts: task queues, interaction zones, timers, inventory slots,
  state machines.
- Menu/UI focus: order tickets, station prompts, timer bars, results summary.
- V1 features: two stations, simple recipes, order queue, scoring.
- Stretch features: more recipes, upgrades, co-op roles, customer patience.
- Expansion hooks: AI customers; local co-op; hosted co-op much later.
- Effort: 3 days. Scores: Learning 5, UI 5, Complexity 4, Reuse 5.

### Endless Runner

- Number: 070
- ID: game-endless-runner
- Category: arcade platform.
- Core loop: dodge obstacles, collect points, survive increasing speed.
- Godot concepts: procedural spawning, parallax, object recycling, animation
  states, difficulty curves.
- Menu/UI focus: one-button start, distance HUD, power-up indicators, retry.
- V1 features: runner, jump/slide, obstacles, score, speed ramp.
- Stretch features: missions, skins, power-ups, generated segments.
- Expansion hooks: AI runner; local score turns; hosted leaderboard.
- Effort: 2 days. Scores: Learning 4, UI 3, Complexity 2, Reuse 4.

### Grappling Hook Room

- Number: 071
- ID: game-grappling-hook-room
- Category: movement prototype.
- Core loop: swing through a room using anchors and momentum.
- Godot concepts: raycasts, joints or custom rope physics, camera smoothing,
  input aiming.
- Menu/UI focus: ability prompt, timer, checkpoint/retry, control hints.
- V1 features: aim, attach, swing, release, hazards, goal.
- Stretch features: moving anchors, collectibles, time medals.
- Expansion hooks: AI is limited; local race ghosts; hosted time trials.
- Effort: 3 days. Scores: Learning 5, UI 3, Complexity 4, Reuse 4.

### Light Reflection Puzzle

- Number: 072
- ID: game-light-reflection-puzzle
- Category: spatial puzzle.
- Core loop: rotate mirrors to guide beams into targets.
- Godot concepts: raycasts, grid placement, puzzle resources, visual effects,
  deterministic validation.
- Menu/UI focus: level select, move counter, selected-piece controls, success
  panel.
- V1 features: emitters, mirrors, blockers, receivers, three levels.
- Stretch features: colored beams, splitters, timed gates.
- Expansion hooks: AI solver; local co-solve; hosted puzzle sharing later.
- Effort: 2 days. Scores: Learning 4, UI 4, Complexity 3, Reuse 4.

### Train Track Planner

- Number: 073
- ID: game-train-track-planner
- Category: route puzzle.
- Core loop: place track pieces to guide trains safely to stations.
- Godot concepts: path graph validation, tile placement, timed agents,
  collision avoidance.
- Menu/UI focus: track palette, start simulation button, objective checklist,
  failure report.
- V1 features: place tracks, train movement, station goals, crash detection.
- Stretch features: switches, multiple trains, schedule timing.
- Expansion hooks: AI route solver; local co-planning; hosted puzzle seeds.
- Effort: 3 days. Scores: Learning 5, UI 5, Complexity 4, Reuse 5.

### Paint Territory Arena

- Number: 074
- ID: game-paint-territory-arena
- Category: area control.
- Core loop: move around, paint tiles, avoid threats, claim more area.
- Godot concepts: TileMap mutation, area scoring, player trails, enemy
  pressure, color ownership.
- Menu/UI focus: territory percentage HUD, match timer, results breakdown.
- V1 features: paint movement, scoring, hazards, timer, win/loss.
- Stretch features: local versus, power-ups, AI painters.
- Expansion hooks: AI opponents; local versus; hosted real-time arena later.
- Effort: 3 days. Scores: Learning 5, UI 4, Complexity 4, Reuse 5.

### Dice Tactics Puzzle

- Number: 075
- ID: game-dice-tactics-puzzle
- Category: turn-based puzzle.
- Core loop: roll or move dice units, use top-face values to solve combat or
  objectives.
- Godot concepts: grid state, turn rules, resources, animation tweens, legal
  action previews.
- Menu/UI focus: action preview, dice face display, undo/restart, level select.
- V1 features: dice movement, face changes, target rules, three puzzles.
- Stretch features: enemies, abilities by face, level editor format.
- Expansion hooks: AI solver; local hot-seat puzzles; hosted daily puzzle.
- Effort: 3 days. Scores: Learning 5, UI 5, Complexity 4, Reuse 5.

### Bubble Shooter

- Number: 076
- ID: game-bubble-shooter
- Category: aiming puzzle.
- Core loop: aim bubbles, match colors, clear the ceiling before it descends.
- Godot concepts: hex-like grid, projectile snapping, match detection, physics
  aiming, tweened clears.
- Menu/UI focus: next-bubble preview, aim guide, level goals, result screen.
- V1 features: launcher, colored bubbles, match clears, falling groups, score.
- Stretch features: power bubbles, level layouts, challenge goals.
- Expansion hooks: AI shot helper; local score race; hosted daily boards.
- Effort: 3 days. Scores: Learning 5, UI 5, Complexity 4, Reuse 4.

### Typing Defense

- Number: 077
- ID: game-typing-defense
- Category: typing action.
- Core loop: type words to defeat approaching enemies before they reach base.
- Godot concepts: text input, enemy spawning, target selection, UI feedback,
  difficulty curves.
- Menu/UI focus: active word highlight, base health, accuracy stats, results.
- V1 features: enemies with words, typed targeting, health, waves, score.
- Stretch features: power words, difficulty modes, stats tracking.
- Expansion hooks: AI word choice; local alternating defense; hosted typing
  leaderboard.
- Effort: 2 days. Scores: Learning 4, UI 5, Complexity 3, Reuse 4.

### Resource Clicker

- Number: 078
- ID: game-resource-clicker
- Category: incremental systems.
- Core loop: click or automate resource generation, buy upgrades, watch rates.
- Godot concepts: UI state binding, timers, data resources, save/load,
  exponential costs.
- Menu/UI focus: upgrade list, resource counters, tooltips, reset/confirm
  dialogs.
- V1 features: resource button, generator, upgrade costs, passive income.
- Stretch features: prestige, achievements, offline progress simulation.
- Expansion hooks: AI advisor is optional; local is limited; hosted saves are
  deferred.
- Effort: 2 days. Scores: Learning 4, UI 5, Complexity 2, Reuse 5.

### Boss Pattern Trainer

- Number: 079
- ID: game-boss-pattern-trainer
- Category: action dodging.
- Core loop: dodge telegraphed attacks, learn patterns, survive phases.
- Godot concepts: attack scripting, timers, hitboxes, animation telegraphs,
  health phases.
- Menu/UI focus: boss health, player health, phase labels, retry and practice
  settings.
- V1 features: player movement, boss attacks, hit detection, phase transition.
- Stretch features: multiple patterns, difficulty toggles, replay analysis.
- Expansion hooks: AI boss patterns; local co-op dodge; hosted challenge seed.
- Effort: 3 days. Scores: Learning 5, UI 4, Complexity 4, Reuse 5.

## Advanced Online And Persistent Concepts

These ideas are larger than the normal one-to-three-day demo target. Keep them
separate from the main catalog until the project has stronger Godot conventions,
save/load patterns, and networking experiments.

### Sector Raiders

- Number: 080
- ID: game-sector-raiders
- Category: persistent space action RPG.
- Core loop: travel between sectors, fight enemies or players, gather cargo, and
  upgrade a ship over repeated sessions.
- Godot concepts: top-down ship movement, projectile combat, sector portals,
  equipment resources, save data, faction zones.
- Menu/UI focus: ship fitting, minimap, cargo inventory, faction status, mission
  tracker, station services.
- V1 features: three sectors, one station, two enemy types, cargo pickups, one
  upgrade path.
- Stretch features: PvP zones, bosses, clans, territory control, persistent
  economy.
- Expansion hooks: AI wingmen; local arena mode; hosted persistent sector
  server.
- Effort: 4-6 weeks. Scores: Learning 5, UI 5, Complexity 5, Reuse 5.

### Scrap Galaxy

- Number: 081
- ID: game-scrap-galaxy
- Category: cooperative space action RPG.
- Core loop: explore planets, fight strange enemies, collect scrap, experiment
  with weapons, and improve a ship.
- Godot concepts: physics movement, procedural loot, weapon modifiers, enemy
  states, boss behaviours, co-op authority boundaries.
- Menu/UI focus: inventory grid, weapon comparison, ship stats, galaxy map,
  co-op ready state.
- V1 features: two planets, four weapons, equipment upgrades, one cooperative
  boss slice.
- Stretch features: procedural weapons, crafting, exotic planets, trading,
  hosted co-op galaxy.
- Expansion hooks: AI companion ships; local split-screen combat; hosted co-op
  galaxy.
- Effort: 4-6 weeks. Scores: Learning 5, UI 4, Complexity 5, Reuse 5.

### Fleet Captain

- Number: 082
- ID: game-fleet-captain
- Category: fleet-management action RPG.
- Core loop: pilot one ship, command support vessels, complete missions, and
  improve the fleet roster.
- Godot concepts: steering behaviours, formations, command systems, equipment
  loadouts, mission data, save data.
- Menu/UI focus: fleet roster, tactical commands, ship fitting, mission log,
  follower status.
- V1 features: player ship, two AI followers, three missions, basic equipment
  progression.
- Stretch features: captured ships, specialist crew, fleet battles, station
  ownership.
- Expansion hooks: AI captain personalities; local fleet duels; hosted faction
  warfare.
- Effort: 3-5 weeks. Scores: Learning 5, UI 5, Complexity 5, Reuse 5.

### Frontier Trader

- Number: 083
- ID: game-frontier-trader
- Category: persistent trading and exploration.
- Core loop: buy goods, travel between systems, react to prices, avoid pirates,
  and grow a trading route.
- Godot concepts: economic simulation, graph navigation, event systems,
  save/load, data-driven markets, route planning.
- Menu/UI focus: market screen, route planner, cargo hold, ship status, price
  history.
- V1 features: six systems, four commodities, dynamic prices, fuel costs, basic
  piracy events.
- Stretch features: manufacturing, player markets, corporations, political
  borders.
- Expansion hooks: AI traders; asynchronous local simulation; hosted shared
  economy.
- Effort: 2-4 weeks. Scores: Learning 5, UI 5, Complexity 4, Reuse 5.

### Sector Arena

- Number: 084
- ID: game-sector-arena
- Category: online arcade space combat.
- Core loop: enter an arena, change ship classes, capture objectives, and
  destroy opponents in short team matches.
- Godot concepts: projectiles, team logic, respawning, arena boundaries,
  objective ownership, multiplayer prediction.
- Menu/UI focus: scoreboard, class selector, radar, objective indicators, match
  results.
- V1 features: one arena, three ship classes, bot team deathmatch, one capture
  point mode.
- Stretch features: persistent rankings, large maps, custom servers, community
  arenas.
- Expansion hooks: bot opponents; local LAN matches; hosted dedicated servers.
- Effort: 3-5 weeks. Scores: Learning 5, UI 3, Complexity 5, Reuse 5.

### Fleet Clockwork

- Number: 085
- ID: game-fleet-clockwork
- Category: asynchronous empire strategy.
- Core loop: construct buildings, research technology, dispatch fleets, and
  expand to new planets through timed actions.
- Godot concepts: timed jobs, offline progression, resource simulation,
  database-friendly persistence, reports.
- Menu/UI focus: build queues, research tree, fleet planner, reports inbox,
  planet overview.
- V1 features: one planet, six buildings, three ships, timed expeditions,
  accelerated local clock.
- Stretch features: alliances, espionage, seasonal galaxies, fleet interception.
- Expansion hooks: AI rival empires; local accelerated mode; hosted persistent
  universe.
- Effort: 2-4 weeks. Scores: Learning 5, UI 5, Complexity 4, Reuse 4.

### Crewship

- Number: 086
- ID: game-crewship
- Category: cooperative spaceship management.
- Core loop: players operate ship stations, travel, fight, route power, and
  repair damage under pressure.
- Godot concepts: shared ship state, interaction stations, subsystem health,
  minigames, role-specific controls, multiplayer authority.
- Menu/UI focus: cockpit stations, power routing, damage report, navigation map,
  role prompts.
- V1 features: pilot, gunner, and engineer stations; one ship; three short
  missions.
- Stretch features: boarding, trading, crew progression, larger ships.
- Expansion hooks: AI crew members; strong local co-op; hosted four-player
  missions.
- Effort: 3-5 weeks. Scores: Learning 5, UI 5, Complexity 5, Reuse 5.

### Shared Platform World

- Number: 087
- ID: game-shared-platform-world
- Category: collaborative building platformer.
- Core loop: build a level while other players explore, solve, and modify it in
  real time.
- Godot concepts: multiplayer editing, tile synchronization, permissions,
  persistent rooms, platform controller reuse.
- Menu/UI focus: building palette, player list, permissions, world browser,
  save/publish flow.
- V1 features: shared tile placement, platforming, saved rooms, four-player
  local or LAN-style session.
- Stretch features: logic blocks, ownership, public worlds, moderation tools.
- Expansion hooks: AI building assistant; local collaborative mode; hosted
  persistent worlds.
- Effort: 3-5 weeks. Scores: Learning 5, UI 5, Complexity 5, Reuse 5.

### Slow Galactic Diplomacy

- Number: 088
- ID: game-slow-galactic-diplomacy
- Category: asynchronous multiplayer strategy.
- Core loop: expand across stars, negotiate alliances, issue orders, and watch
  them resolve over long turns.
- Godot concepts: persistent state, scheduled actions, messaging, fog of war,
  map graph data.
- Menu/UI focus: galaxy map, diplomacy inbox, order planner, event timeline,
  alliance status.
- V1 features: four-player local accelerated galaxy, fleet movement, economy,
  private messages.
- Stretch features: espionage, treaties, custom victory conditions, observers.
- Expansion hooks: AI empires; local accelerated campaigns; hosted week-long
  matches.
- Effort: 3-5 weeks. Scores: Learning 5, UI 5, Complexity 5, Reuse 4.

### Social Dungeon Hub

- Number: 089
- ID: game-social-dungeon-hub
- Category: lightweight social action RPG.
- Core loop: meet players in a shared town, form groups, enter short dungeons,
  collect loot, and return to upgrade.
- Godot concepts: multiplayer lobbies, instancing, inventory, dialogue, combat
  states, party formation.
- Menu/UI focus: chat, party panel, equipment, quest board, dungeon browser,
  loot results.
- V1 features: one town, one dungeon, three classes, basic loot, AI party fill.
- Stretch features: guild halls, trading, rotating events, player housing.
- Expansion hooks: AI party members; local dungeon mode; hosted shared town.
- Effort: 5-8 weeks. Scores: Learning 5, UI 5, Complexity 5, Reuse 5.

### Arcade Club World

- Number: 090
- ID: game-arcade-club-world
- Category: social world and minigame hub.
- Core loop: explore a shared plaza, customize a character, enter minigames, and
  accumulate social progression.
- Godot concepts: avatar customization, scene portals, minigame framework,
  persistent profiles, activity routing.
- Menu/UI focus: wardrobe, friends list, town map, activity browser, tournament
  panel.
- V1 features: shared plaza slice, avatar customization, three local minigames,
  profile save data.
- Stretch features: housing, trading, seasonal events, player-hosted
  tournaments.
- Expansion hooks: AI town characters; strong local minigames; hosted social
  hub.
- Effort: 4-6 weeks. Scores: Learning 5, UI 5, Complexity 5, Reuse 5.

## Advanced 3D And N64-Inspired Concepts

These ideas are larger 3D, XR, or local multiplayer concepts built around one
memorable interaction: climbing, driving, photographing, grappling, piloting,
destroying, or exploring compact worlds.

### Jungle Clamber VR

- Number: 091
- ID: game-jungle-clamber-vr
- Category: VR movement collectathon.
- Core loop: climb, swing, launch, grab, throw, and break objects through compact
  jungle playgrounds while unlocking movement forms and meaningful shortcuts.
- Godot concepts: OpenXR, hand locomotion, climbing surfaces, grab interactions,
  comfort options, collectible tracking, checkpointing.
- Menu/UI focus: wrist-mounted map, ability bracelets, collectible journal,
  comfort settings, movement gain options.
- V1 features: one jungle hub, three movement styles, 30 meaningful
  collectibles, one boss chase, seated or stick-locomotion fallback.
- Stretch features: four-player co-op, character archetypes, mine-cart sections,
  underwater areas, time trials.
- Expansion hooks: AI animal companions; local non-XR play is limited; hosted
  co-op expeditions and races are a long-term fit.
- Effort: 6-10 weeks. Scores: Learning 5, UI 4, Complexity 5, Reuse 5.

### Pocket Collectathon

- Number: 092
- ID: game-pocket-collectathon
- Category: compact 3D platform adventure.
- Core loop: enter small themed worlds, learn movement combinations, defeat
  bosses, and collect keys that transform the hub.
- Godot concepts: third-person controller, spring-arm camera, moving platforms,
  abilities, collectibles, world-state saving.
- Menu/UI focus: world map, move list, collection journal, accessibility
  controls, hub progress.
- V1 features: one hub, three levels, five movement abilities, three bosses.
- Stretch features: character transformations, co-op, challenge variants,
  secret endings.
- Expansion hooks: AI companion hints; local split-screen; hosted speedrun
  ghosts.
- Effort: 4-7 weeks. Scores: Learning 5, UI 3, Complexity 4, Reuse 5.

### Creature Crew

- Number: 093
- ID: game-creature-crew
- Category: creature-possession puzzle platformer.
- Core loop: take control of different robotic animals and use their unique
  bodies to solve environmental puzzles.
- Godot concepts: character possession, shared input interfaces, creature
  abilities, physics interactions, state persistence, puzzle gates.
- Menu/UI focus: creature scanner, ability display, area objectives, collection
  catalogue.
- V1 features: six creatures, one open facility, ten puzzles, one escape
  sequence.
- Stretch features: creature combinations, stealth areas, multiplayer possession
  races.
- Expansion hooks: AI-controlled abandoned creatures; local co-op; hosted puzzle
  challenges.
- Effort: 3-5 weeks. Scores: Learning 5, UI 3, Complexity 4, Reuse 5.

### Demolition Convoy

- Number: 094
- ID: game-demolition-convoy
- Category: vehicle destruction puzzle.
- Core loop: clear a route for an unstoppable convoy by destroying buildings
  with specialized vehicles before time runs out.
- Godot concepts: vehicle controllers, destructible structures, chained physics
  events, route timers, mission scoring.
- Menu/UI focus: convoy map, destruction percentage, vehicle selector, route
  warnings, medal times.
- V1 features: one vehicle, one destructible neighbourhood, one moving convoy,
  modular buildings, medal times.
- Stretch features: four vehicles, collapsing bridges, cooperative crews, city
  editor, dynamic disasters.
- Expansion hooks: AI convoy driver; strong local score competition; hosted
  daily demolition maps.
- Effort: 3-5 weeks. Scores: Learning 5, UI 3, Complexity 4, Reuse 5.

### Temporal Outbreak

- Number: 095
- ID: game-temporal-outbreak
- Category: open-zone alien survival.
- Core loop: travel through a threatened region, commandeer vehicles, rescue
  civilians, and stop timed alien harvest events.
- Godot concepts: open-zone streaming, vehicle entry, event scheduling, civilian
  AI, enemy spawning, regional state.
- Menu/UI focus: regional map, outbreak meter, vehicle status, rescue tracker,
  event alerts.
- V1 features: one rural region, four vehicles, three alien types, five timed
  events.
- Stretch features: different historical eras, large alien bosses, cooperative
  patrols.
- Expansion hooks: AI rescue squads; limited local play; hosted cooperative
  regions.
- Effort: 5-8 weeks. Scores: Learning 5, UI 4, Complexity 5, Reuse 5.

### Jetpack Rangers

- Number: 096
- ID: game-jetpack-rangers
- Category: third-person cooperative shooter.
- Core loop: clear alien-infested areas, rescue captives, use jetpacks to reach
  hidden routes, and defeat bosses.
- Godot concepts: third-person aiming, lock-on targeting, enemy navigation,
  jetpack physics, cooperative revival, rescue objectives.
- Menu/UI focus: weapon wheel, rescue tracker, mission map, character loadout,
  revive prompts.
- V1 features: three characters, four weapons, one planet, one boss, rescue
  objectives.
- Stretch features: local co-op, companion creatures, branching planets, vehicle
  sections.
- Expansion hooks: AI squadmates; local split-screen; hosted three-player
  campaigns.
- Effort: 4-7 weeks. Scores: Learning 5, UI 3, Complexity 5, Reuse 5.

### Toybox Stunt Park

- Number: 097
- ID: game-toybox-stunt-park
- Category: physics platform sandbox.
- Core loop: manipulate objects, operate strange vehicles, and complete
  stunt-based puzzles in a compact amusement park.
- Godot concepts: rigid-body interaction, ropes, pulleys, vehicles, physical
  switches, reusable puzzle components.
- Menu/UI focus: stunt checklist, vehicle selector, collectible inventions,
  reset controls.
- V1 features: one amusement park, three vehicles, fifteen physics challenges.
- Stretch features: level editor, cooperative puzzles, destructible attractions.
- Expansion hooks: AI challenge designer; local shared-screen play; hosted
  player-built parks.
- Effort: 3-5 weeks. Scores: Learning 5, UI 3, Complexity 5, Reuse 5.

### Wildlife Lens

- Number: 098
- ID: game-wildlife-lens
- Category: photography exploration.
- Core loop: travel through habitats, observe creature behaviour, and photograph
  rare interactions for research requests.
- Godot concepts: spline movement, creature schedules, scoring regions, camera
  capture, behavioural state machines.
- Menu/UI focus: camera HUD, photo album, research requests, species catalogue,
  route select.
- V1 features: one route, twelve creatures, photo scoring, repeatable day and
  night variants.
- Stretch features: free-roaming expeditions, bait tools, environmental changes,
  shared galleries.
- Expansion hooks: AI-generated research assignments; local photo comparison;
  hosted weekly photography contests.
- Effort: 2-4 weeks. Scores: Learning 5, UI 5, Complexity 3, Reuse 4.

### Expedition Kart World

- Number: 099
- ID: game-expedition-kart-world
- Category: adventure racing.
- Core loop: explore a hub, discover races, defeat track champions, and unlock
  new vehicles.
- Godot concepts: kart physics, hovercraft and aircraft controllers, checkpoint
  systems, hub progression, boss races.
- Menu/UI focus: vehicle selection, world map, trophy cabinet, time-trial
  ghosts.
- V1 features: one hub, six tracks, kart and hovercraft, one boss race.
- Stretch features: planes, cooperative adventure, track editor, vehicle
  upgrades.
- Expansion hooks: racing bots; excellent local multiplayer; hosted time trials.
- Effort: 4-7 weeks. Scores: Learning 5, UI 4, Complexity 5, Reuse 5.

### Backroad Battle Racing

- Number: 100
- ID: game-backroad-battle-racing
- Category: exploration-focused arcade racing.
- Core loop: race through long environmental courses while finding shortcuts,
  secrets, and alternate routes.
- Godot concepts: arcade vehicle physics, branching checkpoints, environmental
  destruction, opponent AI, route discovery.
- Menu/UI focus: course map, shortcut discoveries, vehicle garage, event
  selection.
- V1 features: three long tracks, four cars, shortcuts, local split-screen.
- Stretch features: weather, chase events, stunt collectibles, track variations.
- Expansion hooks: AI racers; excellent local multiplayer; hosted ghost
  competitions.
- Effort: 3-5 weeks. Scores: Learning 5, UI 3, Complexity 4, Reuse 5.

### Mountain Mischief

- Number: 101
- ID: game-mountain-mischief
- Category: party snowboarding.
- Core loop: race down mountains, perform tricks, and interfere with opponents
  using items and environmental abilities.
- Godot concepts: slope physics, trick detection, race checkpoints, item
  systems, terrain generation.
- Menu/UI focus: trick meter, race position, equipment shop, mountain map.
- V1 features: three courses, four riders, tricks, six items.
- Stretch features: mountain hub, avalanche events, board customization, course
  editor.
- Expansion hooks: racing bots; excellent local multiplayer; hosted seasonal
  tournaments.
- Effort: 3-5 weeks. Scores: Learning 5, UI 3, Complexity 4, Reuse 5.

### Island Wake

- Number: 102
- ID: game-island-wake
- Category: water racing and stunt game.
- Core loop: race personal watercraft through changing waves while balancing
  speed, turning, and stability.
- Godot concepts: buoyancy approximations, procedural waves, vehicle handling,
  weather states, course gates.
- Menu/UI focus: course radar, lap information, balance indicator, weather
  forecast.
- V1 features: two watercraft, three courses, dynamic waves, time trials.
- Stretch features: storm races, rescue events, open-water exploration, local
  multiplayer.
- Expansion hooks: AI racers; local split-screen; hosted weekly conditions.
- Effort: 3-5 weeks. Scores: Learning 5, UI 2, Complexity 5, Reuse 4.

### Rescue Wings

- Number: 103
- ID: game-rescue-wings
- Category: relaxed aviation challenge.
- Core loop: complete precision flying, landing, rescue, and photography
  challenges using unusual aircraft.
- Godot concepts: simplified flight physics, rings and checkpoints, scoring
  zones, wind simulation, replay cameras.
- Menu/UI focus: instruments, mission briefing, medal scores, replay camera.
- V1 features: hang glider, gyrocopter, jetpack, six missions.
- Stretch features: island free flight, emergencies, cooperative rescue
  missions.
- Expansion hooks: AI instructors; pass-and-play scores; hosted flight
  challenges.
- Effort: 2-4 weeks. Scores: Learning 5, UI 3, Complexity 4, Reuse 4.

### Branching Star Squadron

- Number: 104
- ID: game-branching-star-squadron
- Category: arcade rail shooter.
- Core loop: fly short missions, rescue allies, lock onto targets, and discover
  alternate routes through performance objectives.
- Godot concepts: spline movement, lock-on weapons, scripted encounters,
  branching campaign state, wingmate AI.
- Menu/UI focus: targeting display, wingmate status, route map, mission score.
- V1 features: four missions, two route branches, three weapons, one boss.
- Stretch features: all-range combat, cooperative wingmates, procedural
  challenge runs.
- Expansion hooks: AI squad dialogue; local cooperative gunners; hosted score
  attacks.
- Effort: 3-5 weeks. Scores: Learning 5, UI 3, Complexity 4, Reuse 5.

### Reactor League

- Number: 105
- ID: game-reactor-league
- Category: extreme anti-gravity racing.
- Core loop: maintain high speed, manage vehicle energy, boost strategically,
  and eliminate rivals on hazardous tracks.
- Godot concepts: spline-assisted vehicle physics, magnetic track adhesion,
  boost energy, collision damage, large racing fields.
- Menu/UI focus: energy bar, speedometer, rival tracker, machine tuning.
- V1 features: six vehicles, four tracks, boost, collision damage.
- Stretch features: track generator, elimination league, vehicle construction.
- Expansion hooks: racing bots; local split-screen; hosted tournaments.
- Effort: 4-6 weeks. Scores: Learning 5, UI 3, Complexity 5, Reuse 5.

### Briefcase Protocol

- Number: 106
- ID: game-briefcase-protocol
- Category: objective-based arena shooter.
- Core loop: compete in compact maps using unusual objectives such as briefcase
  capture, territory control, and elimination variants.
- Godot concepts: first-person controller, hitscan weapons, inventory,
  objective scripting, bot AI, multiplayer synchronization.
- Menu/UI focus: weapon inventory, objective tracker, radar, match setup,
  scoreboard.
- V1 features: two maps, six weapons, briefcase capture, elimination and
  territory modes.
- Stretch features: gadgets, bots with personalities, destructible doors,
  asymmetric missions.
- Expansion hooks: strong AI bots; excellent local split-screen; hosted private
  matches.
- Effort: 4-7 weeks. Scores: Learning 5, UI 3, Complexity 5, Reuse 5.

### Primal Expedition

- Number: 107
- ID: game-primal-expedition
- Category: exploration shooter.
- Core loop: navigate dense wilderness, hunt creatures, uncover ruins, and
  assemble powerful weapons.
- Godot concepts: first-person combat, creature AI, fog and visibility,
  interconnected level design, weapon progression.
- Menu/UI focus: weapon wheel, compass, ruin map, creature journal.
- V1 features: one jungle region, five creatures, four weapons, one ruin.
- Stretch features: climbing, survival systems, cooperative expeditions, giant
  bosses.
- Expansion hooks: AI tracker companion; local play is limited; hosted co-op
  hunting.
- Effort: 4-7 weeks. Scores: Learning 5, UI 3, Complexity 5, Reuse 5.

### Bomb Fortress

- Number: 108
- ID: game-bomb-fortress
- Category: 3D bomb puzzle arena.
- Core loop: place bombs, chain explosions, throw opponents, and reshape arena
  routes in short local matches.
- Godot concepts: grid-aware explosions, bomb physics, destructible terrain,
  local multiplayer, power-ups, match management.
- Menu/UI focus: power-up display, round score, arena overview, modifier
  selection.
- V1 features: four-player local play, three arenas, throwable bombs,
  destructible blocks.
- Stretch features: adventure puzzles, remote bombs, moving arenas, online
  matchmaking.
- Expansion hooks: AI bombers; excellent local multiplayer; hosted party rooms.
- Effort: 1-3 weeks. Scores: Learning 5, UI 3, Complexity 3, Reuse 5.

### Pocket Party Stadium

- Number: 109
- ID: game-pocket-party-stadium
- Category: local minigame collection.
- Core loop: compete in rapid physical and timing-based challenges across a
  tournament playlist.
- Godot concepts: reusable round manager, scene switching, shared input
  framework, scoring, minigame rules.
- Menu/UI focus: player join screen, instructions, tournament board, results,
  minigame voting.
- V1 features: six minigames, four players, tournament playlist.
- Stretch features: team games, modifiers, online rooms, community-created
  games.
- Expansion hooks: AI fill players; excellent local play; hosted party lobbies.
- Effort: 2-4 weeks. Scores: Learning 5, UI 4, Complexity 4, Reuse 5.

### Clockwork Village

- Number: 110
- ID: game-clockwork-village
- Category: repeating-time adventure simulation.
- Core loop: investigate a small village over a repeating cycle and alter
  interconnected character schedules.
- Godot concepts: scheduled NPC behaviour, persistent flags, dialogue graphs,
  time simulation, save-state separation.
- Menu/UI focus: timeline notebook, character relationships, quest clues, cycle
  controls.
- V1 features: one village, eight characters, one day cycle, three
  interconnected mysteries.
- Stretch features: alternate timelines, disguises, procedural incidents,
  cooperative investigation.
- Expansion hooks: AI-generated rumours as optional flavour; local play is
  limited; hosted shared mystery seeds.
- Effort: 4-7 weeks. Scores: Learning 5, UI 5, Complexity 5, Reuse 5.

### Paperbound Quest

- Number: 111
- ID: game-paperbound-quest
- Category: 2.5D comedic role-playing game.
- Core loop: explore diorama environments, recruit companions, and use timed
  inputs in turn-based battles.
- Godot concepts: 2D characters in 3D spaces, dialogue systems, turn queues,
  timed-action combat, companion abilities.
- Menu/UI focus: party screen, badge loadout, dialogue boxes, battle commands.
- V1 features: one town, one dungeon, two companions, six enemy types.
- Stretch features: branching dialogue, cooking, badges, audience reactions.
- Expansion hooks: AI battle hints; local second-player companion; hosted
  challenge battles.
- Effort: 4-7 weeks. Scores: Learning 5, UI 5, Complexity 4, Reuse 5.

### Grapple Circuit

- Number: 112
- ID: game-grapple-circuit
- Category: arcade wrestling sandbox.
- Core loop: grapple, counter, use the environment, build momentum, and trigger
  finishing moves.
- Godot concepts: hierarchical combat states, contextual animations, stamina,
  grappling sockets, local multiplayer.
- Menu/UI focus: momentum meters, wrestler creator, move selection, match rules.
- V1 features: four wrestlers, one ring, grapples, counters, pinning.
- Stretch features: backstage arenas, character creator, tournaments, tag teams.
- Expansion hooks: AI wrestlers; excellent local multiplayer; hosted leagues.
- Effort: 4-7 weeks. Scores: Learning 5, UI 4, Complexity 5, Reuse 4.
