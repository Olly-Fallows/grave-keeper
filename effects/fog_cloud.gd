extends Sprite2D

var velocity = 1

func _process(delta: float) -> void:
	global_position.x += delta*velocity
	if velocity > 0:
		if global_position.x > get_viewport_rect().size.x+32:
			queue_free()
	else:
		if global_position.x < -32:
			queue_free()
