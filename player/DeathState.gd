extends State

@export var death_animation : String = "death"

func state_process(delta):
	playback.travel(death_animation)
	get_tree().change_scene_to_file("res://levels/restart/restart.tscn")
