extends CharacterBody3D

const SPEED := 2.45

var avatar: Node3D
var _clock := 0.0


func _ready() -> void:
	add_to_group("player")


func _physics_process(_delta: float) -> void:
	var direction := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	velocity = Vector3(direction.x, 0, direction.y) * SPEED
	move_and_slide()
	position.x = clampf(position.x, -7.75, 7.75)
	position.z = clampf(position.z, -3.55, 2.5)
	if direction.length_squared() > 0.0:
		avatar.rotation.y = lerp_angle(avatar.rotation.y, atan2(direction.x, direction.y), 0.22)


func _process(delta: float) -> void:
	_clock += delta * (7.0 if velocity.length_squared() > 0.01 else 2.0)
	avatar.position.y = sin(_clock) * (0.08 if velocity.length_squared() > 0.01 else 0.03)
