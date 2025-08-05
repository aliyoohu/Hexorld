extends "res://levels/level_1.gd"

@export var distance : float
@onready var player : CharacterBody2D = $Player
@onready var boss : CharacterBody2D = $SkeletonBoss
@export var player_vector : Vector2
@export var boss_vector : Vector2

func _ready():
	DialogManager.dialog_count = 0

func _process(_delta):
	if $Player != null:
		player_vector = player.position
		$Camera2D.position.x = $Player.position.x
	else:
		get_tree().change_scene_to_file("res://levels/restart/restart.tscn")
	if $SkeletonBoss != null:
		boss_vector = boss.position
		if $SkeletonBoss != null && $Player != null:
			distance = player_vector.distance_to(boss_vector)
		else:
			distance = 0


func _on_exit_level_body_entered(body):
	if body.name == "Player":
		get_tree().change_scene_to_file("res://levels/final/final.tscn")
