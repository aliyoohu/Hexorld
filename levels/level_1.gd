extends Node2D

func _ready():
	DialogManager.dialog_count = 0

func _process(_delta):
	$Camera2D.position.x = $Player.position.x


func _on_lava_body_entered(body):
	if body.name == "Player":
		get_tree().change_scene_to_file("res://levels/restart/restart_lava.tscn")
