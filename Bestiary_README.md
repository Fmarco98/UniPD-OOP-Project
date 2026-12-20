# Bestiary

Object-Oriented Programming lab project, University of Padua, academic year
2026/27. The game already works: the assignment is to design and implement
the bestiary, that is the enemies and their behaviours.

The specification and the report template are written in Italian, the
official language of the course.

## Contents

```
specification/   project specification (Typst)
report.md        report template
project/         game skeleton (Godot project)
```

The specification compiled to PDF and the skeleton archive are attached to the
[release](https://github.com/Unipd-Object-Oriented-Programming/bestiary/releases/latest)
of the academic year. To build the specification:

```bash
typst compile specification/specification.typ
```

## Requirements

Godot 4.7.2, standard version (not .NET). Godot is a single executable and
needs no installation: start it and import the `project` folder.

## Controls

| Action  | Keys                |
|---------|---------------------|
| Move    | WASD or arrow keys  |
| Attack  | Space or J          |
| Restart | R                   |

## Project structure

Paths are relative to the `project` folder.

```
actors/
  actor.gd               abstract base class of the player and the enemies
  player/                player, weapon and player states
  enemies/
    enemy.tscn           base scene of every enemy
    enemy.gd
    states/              enemy states
    slime/slime.tscn     example enemy
common/
  state_machine/         State, StateMachine and StateAnimator
  components/            health, hitbox, hurtbox, perception
levels/                  arena and tile set
ui/                      game interface
assets/                  graphics
```

The work happens mostly in `actors/enemies/`. The `common/` and
`actors/player/` folders are the game infrastructure and should not need
changes.

## State machine

Every actor has a `StateMachine` node whose children are the states. The
machine starts from the state set in `initial_state` and delegates `enter`,
`exit`, `handle_input`, `update` and `physics_update` to the current state.
Transitions use references to other states, exported and connected from the
Inspector:

```gdscript
class_name EnemyChaseState
extends EnemyState

@export var speed: float = 45.0
@export var on_target_lost: State

func physics_update(_delta: float) -> void:
	if not _enemy.has_target():
		_transition_to(on_target_lost)
		return
	_enemy.move(_enemy.global_position.direction_to(_enemy.get_target_position()), speed)
```

An enemy state interacts with the world only through its own enemy
(`_enemy`), which exposes movement, health and target perception.

The machine checks its configuration. In the editor it shows a warning icon
in the Scene dock when `initial_state` is not set or a child has no state
script. While playing, a transition to a state that is not set, or that
belongs to another machine, stops the game with an error message.

### Creating a new state

1. Create in `actors/enemies/states/` a script that extends `EnemyState`,
   with a `class_name` ending in `State` (for example `EnemyFleeState`).
2. Implement `physics_update` and, if needed, the other methods.
3. Export the parameters with `@export` and the transitions as variables of
   type `State`.

### Creating a new enemy

1. Right-click `actors/enemies/enemy.tscn` and choose *New Inherited Scene*;
   save it in a new folder, for example `actors/enemies/ghost/ghost.tscn`.
2. Assign a texture to `Sprite2D` (an `AtlasTexture` on
   `assets/tiny_dungeon/tilemap_packed.png`, with a 16×16 region).
3. Add the states as children of `StateMachine`, set their parameters and
   connect the transitions; set `initial_state`. The base scene has no
   states, so its `StateMachine` shows a warning icon; in the inherited
   scene the icon disappears once `initial_state` is set.
4. Add an instance of the enemy to the `Entities/Enemies` node of the arena.

### Animations that follow the states

`StateAnimator` plays an animation for each state of a machine, without any
animation code in the states:

1. Add an `AnimationPlayer` to the enemy scene and create the animations,
   each named after a state node (for example `Chase`), plus a `RESET`
   animation with the initial value of every animated property.
2. Add a `Node` with the script `common/state_machine/state_animator.gd` and
   set `machine` and `player` in the Inspector.

When the machine enters a state, the player plays the animation with the same
name, or `RESET` if there is none. After renaming a state node, rename its
animation too.

## Collision layers

Physical interactions are handled by collision layers, not by checks on the
type of objects.

| Layer | Name             | Used by                                  |
|-------|------------------|------------------------------------------|
| 1     | `world`          | walls                                    |
| 2     | `player`         | player body, detected by the enemies     |
| 3     | `enemies`        | enemy bodies                             |
| 4     | `player_hurtbox` | area where the player can be hit         |
| 5     | `enemy_hurtbox`  | area where the enemies can be hit        |

## Report

`report.md` is the report template, and using it is mandatory. Its comments
explain the content of each section and do not appear in the PDF to deliver.
The archive to deliver contains the report both as Markdown (with the images
it uses) and as PDF, and the `project` folder, without the `.godot` subfolder.
The delivered Markdown keeps the structure of the template (same sections in
the same order, same titles or their translation), and the PDF is generated
from it.

## Web export

The project has a `Web` export preset, for publishing the game on a web page
(for example on GitHub Pages or itch.io). It needs the export templates of
Godot 4.7.2 (*Editor › Manage Export Templates*) and exports to `build/web/`,
next to the `project` folder; create the folder before exporting. The build
does not use threads, so it works on any static web host.

Exports are not part of the delivery.

## Credits

Code released under the MIT license (see `LICENSE`).

Graphics: [Tiny Dungeon](https://kenney.nl/assets/tiny-dungeon) by Kenney,
CC0 license (see `project/assets/tiny_dungeon/LICENSE.txt`).
