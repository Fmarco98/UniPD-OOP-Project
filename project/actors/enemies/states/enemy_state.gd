@abstract
class_name EnemyState
extends State
## Enemy state: gives subclasses access to the [Enemy].

# Used by the subclasses, not by this class.
@warning_ignore("unused_private_class_variable")
@onready var _enemy: Enemy = owner as Enemy
