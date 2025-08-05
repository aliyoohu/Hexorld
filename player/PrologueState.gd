extends State

class_name PrologueState

@export var air_state : State

func state_process(delta):
	if (!character.is_on_floor()):
		next_state = air_state

func state_input(event : InputEvent):
	pass
