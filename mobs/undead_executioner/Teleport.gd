extends FiniteState

var can_transition: bool = false
var teleport_vector : Vector2

func enter():
	super.enter()
	animation_player.play("skill")
	await animation_player.animation_finished
	can_transition = true
 
 
func teleport():
	#print(owner.player_teleport)
	teleport_vector.x = owner.player_teleport.x
	#teleport_vector.y = owner.player_teleport.y - 80
	teleport_vector.y = 592
	owner.position = teleport_vector
 
 
func transition():
	if can_transition:
		get_parent().change_state("Attack")
		can_transition = false
