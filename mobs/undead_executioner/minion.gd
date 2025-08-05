extends CharacterBody2D
 
@onready var player = get_parent().find_child("Player")
@onready var animation = $AnimatedSprite2D
 
func _ready():
	set_physics_process(false)
	await animation.animation_finished
	set_physics_process(true)
	animation.play("idle")
 
func _physics_process(_delta):
	#var direction = player.position - position
	#velocity = direction.normalized() * 60
	var direction = (player.position - self.position).normalized()
	velocity.x = direction.x * 100
	velocity.y = direction.y * 100
	move_and_slide()
 
func take_damage(amount):
	queue_free()
