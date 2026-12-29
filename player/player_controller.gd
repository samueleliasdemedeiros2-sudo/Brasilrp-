extends CharacterBody3D

const WALK_SPEED := 5.0
const RUN_SPEED := 7.5
const JUMP_VELOCITY := 4.5
const CAMERA_SENSITIVITY := 0.004

@onready var camera_pivot: Node3D = $CameraPivot
@onready var controls: TouchControls = get_node_or_null("/root/Main/HUD/TouchControls")

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= get_gravity().length() * delta

	var input_vector := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var jump_pressed := Input.is_action_just_pressed("jump")
	var sprint_pressed := Input.is_action_pressed("sprint")

	if controls != null:
		input_vector += controls.movement_vector
		input_vector = input_vector.limit_length(1.0)
		jump_pressed = jump_pressed or controls.consume_jump()
		sprint_pressed = sprint_pressed or controls.sprint_pressed
		var camera_delta: Vector2 = controls.consume_camera_delta()
		camera_pivot.rotation.y -= camera_delta.x * CAMERA_SENSITIVITY
		camera_pivot.rotation.x = clampf(
			camera_pivot.rotation.x - camera_delta.y * CAMERA_SENSITIVITY,
			deg_to_rad(-55.0),
			deg_to_rad(20.0)
		)

	if jump_pressed and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var camera_basis := camera_pivot.global_basis
	var forward := -camera_basis.z
	forward.y = 0.0
	forward = forward.normalized()
	var right := camera_basis.x
	right.y = 0.0
	right = right.normalized()
	var direction := (right * input_vector.x) + (forward * -input_vector.y)

	if direction.length_squared() > 0.001:
		direction = direction.normalized()
		velocity.x = direction.x * (RUN_SPEED if sprint_pressed else WALK_SPEED)
		velocity.z = direction.z * (RUN_SPEED if sprint_pressed else WALK_SPEED)
		rotation.y = lerp_angle(rotation.y, atan2(-direction.x, -direction.z), 10.0 * delta)
	else:
		velocity.x = move_toward(velocity.x, 0.0, WALK_SPEED * 5.0 * delta)
		velocity.z = move_toward(velocity.z, 0.0, WALK_SPEED * 5.0 * delta)

	move_and_slide()
