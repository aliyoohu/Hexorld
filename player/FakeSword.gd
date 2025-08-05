extends Area2D

func _on_body_entered(body):
	if body.name == "SkeletonBoss" or body.name == "Minion":
		body.take_damage(8)
