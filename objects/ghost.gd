extends Node2D
class_name Ghost

var happiness: float = 15
var stressors: int = 0

signal dead

func add_stressor() -> void:
	stressors += 1
	
func remove_stressor() -> void:
	stressors -= 1
	
func _physics_process(delta: float) -> void:
	if happiness <= 0:
		dead.emit()
	happiness -= delta*stressors
	if stressors == 0:
		happiness += delta*0.2

func _process(_delta: float) -> void:
	$AnimatedSprite2D.frame = ceilf(4-((happiness/10)*4))
