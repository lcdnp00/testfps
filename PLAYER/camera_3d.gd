extends Camera3D

var mouse_sens : float = 0.3
var rotate_vertical_mod : float = 0.05

func _input(event) -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	if event is InputEventMouseMotion:
		rotation.y += deg_to_rad(-event.relative.x*mouse_sens)
		var changev=-event.relative.y * mouse_sens * rotate_vertical_mod
		rotation.x = clampf(rotation.x + changev, -1.40, 1.40)

func head_bob(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	head_bob(delta)
