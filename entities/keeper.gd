extends CharacterBody2D

var carrying: Interactable = null

const SPEED = 150
const ACCEL = 30

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		var areas = $InteractCheck.get_overlapping_areas()
		var cull = []
		for a in areas:
			if a is not Interactable:
				cull.append(a)
			if carrying == null:
				if a.can_pickup == false:
					cull.append(a)
		areas.erase(carrying)
		for c in cull:
			areas.erase(c)
		if carrying != null:
			for a in areas:
				if carrying.name == "WateringCan":
					if a.name == "Grass":
						a.reset()
						return
				elif carrying.name == "Broom":
					if a.name == "Gravestone":
						a.reset()
						return
			drop_item()
			return
		else:
			if areas.size() == 0:
				return
			var closest = areas[0]
			for a in areas:
				if (global_position-a.global_position).length() < (global_position-closest.global_position).length():
					closest = a
			carrying = closest
			carrying.z_index += 1

func drop_item() -> void:
	carrying.global_position = global_position
	carrying.z_index -= 1
	carrying = null

func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down").normalized()
	velocity = lerp(velocity, direction*SPEED, delta*ACCEL)
	move_and_slide()
	if carrying:
		carrying.global_position = global_position + Vector2(0, -10)

func _process(_delta: float) -> void:
	if velocity.x < 0:
		$AnimatedSprite2D.flip_h = true
	if velocity.x > 0:
		$AnimatedSprite2D.flip_h = false
	if velocity.length() >= SPEED*0.75:
		$AnimatedSprite2D.play("run")
	else:
		$AnimatedSprite2D.play("default")
