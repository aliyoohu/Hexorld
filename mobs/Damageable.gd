extends Node

signal on_hit(node : Node, damage_taken : int)
@export var death_animation_name : String = "death"
@export var health : float = 20:
	get:
		return health
	set(value):
		SignalBus.emit_signal("on_health_changed", get_parent(), value - health)
		health = value

func hit(damage : int):
	health -= damage
	
	emit_signal("on_hit", get_parent(), damage)



func _on_animation_tree_animation_finished(anim_name):
	if (anim_name == death_animation_name):
		#enemy is finished and deleted from game
		get_parent().queue_free()
