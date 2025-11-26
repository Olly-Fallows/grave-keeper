extends Label

signal next

func _input(event: InputEvent) -> void:
	if visible:
		if event.is_action_pressed("ui_accept"):
			next.emit()
			queue_free()

func make_visible() -> void:
	visible = true
