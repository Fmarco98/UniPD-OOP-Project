@abstract
class_name PlayerState
extends State
## Player state: gives subclasses access to the [Player].

# Used by the subclasses, not by this class.
@warning_ignore("unused_private_class_variable")
@onready var _player: Player = owner as Player
