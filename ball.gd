extends RigidBody2D

func _on_body_entered(body: Node) -> void:
	#velocity = Vector2.ZERO;
	print("Impact detected")
	$CollisionShape2D.set_deferred("disabled",true)
	await get_tree().create_timer(1.0).timeout
	queue_free()


func _on_draw() -> void:
	await get_tree().create_timer(1).timeout
	queue_free()
