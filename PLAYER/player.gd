extends CharacterBody3D

var dir : Vector2 = Vector2.ZERO
var id : Vector3
var gravity : float = -11.0
var jump_speed : float = 5.0
var walk_speed : float = 15.0

func player_translate(input_dir: Vector3) -> void:
	if Input.is_action_just_pressed("ju") and is_on_floor():
		velocity.y = jump_speed
	velocity = Vector3((id * $playercam.basis).x * walk_speed, velocity.y + gravity * get_physics_process_delta_time(), -(id * $playercam.basis).z * walk_speed)

func _physics_process(delta: float) -> void:
	dir = Input.get_vector("le", "ri", "do", "up")
	id = Vector3(dir.x, 0.0, dir.y)
	player_translate(id)
	move_and_slide()
