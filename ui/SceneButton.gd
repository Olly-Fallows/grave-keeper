extends TextureButton

@export
var scene: String 

func _ready() -> void:
	if scene != null:
		pressed.connect(func():
			ButtonClick.play()
			get_tree().change_scene_to_file(scene))
