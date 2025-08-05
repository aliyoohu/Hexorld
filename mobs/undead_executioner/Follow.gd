extends FiniteState

@onready var player_d : float

func _enter_tree():
	randomize()
 
func enter():
	super.enter()
	owner.set_physics_process(true)
	animation_player.play("idle")
 
func exit():
	super.exit()
	owner.set_physics_process(false)
 
func transition():
	player_d = owner.player_distance
	if player_d < 110:
		get_parent().change_state("Attack")
	if player_d > 600:
		var chance = randi() % 2
		match chance:
			0:
				get_parent().change_state("SpawnMinion")
			1:
				get_parent().change_state("Teleport")
