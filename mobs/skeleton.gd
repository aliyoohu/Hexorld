extends CharacterBody2D

@onready var animation_tree : AnimationTree = $AnimationTree
@export var direction_simple : Vector2 = Vector2.ZERO
@onready var sprite : Sprite2D = $Sprite2D
@export var idle_animation_node : String = "idle"
@onready var state_machine : CharacterStateMachine = $CharacterStateMachine

var SPEED = 50
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var player
var chase = false

func _ready():
	animation_tree.active = true

func _physics_process(delta):
	#Gravity of skeleton
	velocity.y += gravity * delta
	if chase == true:
		player = get_node("../Player")
		var direction = (player.position - self.position).normalized()
		if direction.x > 0:
			direction_simple = Vector2.RIGHT
		else:
			direction_simple = Vector2.LEFT
		velocity.x = direction_simple.x * SPEED
	else:
		velocity.x = 0
	update_animation_parameters()
	update_facing_direction()
	move_and_slide()
	

func update_animation_parameters():
	animation_tree.set("parameters/Move/blend_position", direction_simple.x)

func update_facing_direction():
	if direction_simple.x > 0:
		sprite.flip_h = false
	elif direction_simple.x < 0:
		sprite.flip_h = true

func _on_player_detection_body_entered(body):
	if body.name == "Player":
		chase = true


func _on_player_detection_body_exited(body):
	if body.name == "Player":
		chase = false
