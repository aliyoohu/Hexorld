extends CharacterBody2D

@export var player_teleport : Vector2
@export var player_distance : float
@onready var player = get_parent().find_child("Player")
@onready var animated_sprite = $AnimatedSprite2D
@onready var progress_bar = $UI/ProgressBar
@onready var scythe : CollisionShape2D = $Scythe/CollisionShape2D
@export var direction_simple : Vector2 = Vector2.ZERO
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

var direction : Vector2
var SPEED = 100

var health: = 60:
	set(value):
		health = value
		progress_bar.value = value
		if value <= 0:
			progress_bar.visible = false
			get_node("../BlockPlayer").queue_free()
			find_child("FiniteStateMachine").change_state("Death")

func _ready():
	$Scythe/CollisionShape2D.disabled = true
	set_physics_process(false)

 
func _process(_delta):
	player_distance = get_parent().distance
	player_teleport = get_parent().player_vector

	direction = (player.position - self.position).normalized()
 
	if direction.x < 0:
		animated_sprite.flip_h = true
		direction_simple = Vector2.LEFT
		scythe.position.x = -64
	else:
		animated_sprite.flip_h = false
		direction_simple = Vector2.RIGHT
		scythe.position.x = 64
 
func _physics_process(delta):
	velocity.y += gravity * delta
	if player_distance == 0:
		direction = Vector2.ZERO
	else:
		velocity.x = direction_simple.x * SPEED
	move_and_slide()
 
func take_damage(amount):
	health -= amount
