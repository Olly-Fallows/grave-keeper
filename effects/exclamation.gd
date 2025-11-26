extends Sprite2D

var velocity: float = -200
var gravity: float = 900
var start_pos: float 

func _ready() -> void:
	start_pos = global_position.y

func _physics_process(delta: float) -> void:
	if velocity < 0:
		global_position.y += delta*velocity
		velocity += gravity*delta
	else:
		global_position.y = lerp(global_position.y, start_pos, 2*delta)
	if global_position.y > start_pos-2:
		queue_free()
