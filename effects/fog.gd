extends Node2D

var fogs: Array = [
	"res://assets/fog/1.png",
	"res://assets/fog/2.png",
	"res://assets/fog/3.png",
	"res://assets/fog/4.png",
	"res://assets/fog/5.png"
]

var cooldown: float = 0.25
var time: float = 0

func _physics_process(delta: float) -> void:
	if time <= 0:
		var cloud = preload("res://effects/FogCloud.tscn").instantiate()
		var pos = [-32, 32+get_viewport_rect().size.x]
		cloud.texture = ImageTexture.create_from_image(Image.load_from_file(fogs.pick_random()))
		cloud.global_position = Vector2(
			pos.pick_random(),
			randi_range(0, int(get_viewport_rect().size.y))
		)
		if cloud.global_position.x < 0:
			cloud.velocity = 50+randfn(-20, 20)
		else:
			cloud.velocity = -50+randfn(-20, 20)
		add_child(cloud)
		time = cooldown
	else:
		time -= delta
