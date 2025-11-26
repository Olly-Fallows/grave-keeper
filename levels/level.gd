extends Node2D

var events: Array

@export
var next_level: String

var active: int = 0

@export
var hard_mode: bool = false

var cleared_screen = preload("res://ui/Cleared.tscn")
var failed_screen = preload("res://ui/Failed.tscn")

func _ready() -> void:
	get_tree().paused = false
	events = get_tree().get_nodes_in_group("Gravestone")
	events.append_array(get_tree().get_nodes_in_group("Grass"))
	
	var ghosts = get_tree().get_nodes_in_group("Ghost")
	for g in ghosts:
		g.dead.connect(restart_level)
	
	for e in events:
		e.started.connect(add_event)
		e.completed.connect(remove_event)

func trigger_event() -> void:
	if events.size() > 0:
		var event = events.pick_random()
		event.start()
		events.erase(event)
	else:
		if active <= 0:
			change_level()

func restart_level() -> void:
	get_tree().paused = true
	var screen = failed_screen.instantiate()
	add_child(screen)
	screen.grab_focus()

func change_level() -> void:
	if next_level != null:
		get_tree().paused = true
		var screen = cleared_screen.instantiate()
		add_child(screen)
		screen.get_node("Next").scene = next_level
		screen.grab_focus()

func add_event() -> void:
	active += 1
	
func remove_event() -> void:
	active -= 1
	if active <= 0 and hard_mode:
		active = 0
		trigger_event()
	if active <= 0 and events.size() <= 0:
		change_level()
