extends TextureButton


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(func():
		ButtonClick.play()
		get_tree().reload_current_scene())
