extends Interactable

@export
var ghost: Ghost

var mark: PackedScene = preload("res://effects/Exclamation.tscn")
var sfx = preload("res://effects/ActionDone.tscn")

signal started
signal completed

var active: bool = false

func start():
	if active:
		return
	active = true
	$AnimatedSprite2D.play("default")
	ghost.add_stressor()
	var m = mark.instantiate()
	add_child(m)
	started.emit()

func reset():
	if not active:
		return
	active = false
	$AnimatedSprite2D.play("default", -3)
	print($AnimatedSprite2D.speed_scale)
	ghost.remove_stressor()
	completed.emit()
	add_child(sfx.instantiate())
