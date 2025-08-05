extends FiniteState

func enter():
	super.enter()
	$"../../HurtBox".queue_free()
	$"../../Scythe/CollisionShape2D".disabled = true
	animation_player.play("death")
 
func boss_slained():
	animation_player.play("boss_slained")
