extends State

class_name HitState

@export var damageable : Damageable
@export var character_state_machine : CharacterStateMachine
@export var dead_state : State
@export var death_animation_node : String = "death"
@export var hit_animation_node : String = "hit"

func _ready():
	damageable.connect("on_hit", on_damageable_hit)

func on_damageable_hit(node : Node, damage_amount : int):
	if damageable.health > 0:
		emit_signal("interrupt_state", self)
		playback.travel(hit_animation_node)
	else:
		emit_signal("interrupt_state", dead_state)
		playback.travel(death_animation_node)
