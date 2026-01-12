extends CharacterBody3D

@export var speed := 5.0
@export var jump_velocity := 4.5
@export var look_speed := 2.0


func _physics_process(delta):
# Gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

# Jump (Space)
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_velocity

# Movement (WASD)
	var move_input := Vector2.ZERO

	if Input.is_key_pressed(KEY_W):
		move_input.y -= 1
	if Input.is_key_pressed(KEY_S):
		move_input.y += 1
	if Input.is_key_pressed(KEY_A):
		move_input.x -= 1
	if Input.is_key_pressed(KEY_D):
		move_input.x += 1

	var direction := (transform.basis * Vector3(move_input.x, 0, move_input.y)).normalized()

	velocity.x = direction.x * speed
	velocity.z = direction.z * speed

# Look with arrow keys
	if Input.is_key_pressed(KEY_LEFT):
		rotation.y += look_speed * delta
	if Input.is_key_pressed(KEY_RIGHT):
		rotation.y -= look_speed * delta

	if Input.is_key_pressed(KEY_UP):
		$CameraPivot.rotation.x -= look_speed * delta
	if Input.is_key_pressed(KEY_DOWN):
		$CameraPivot.rotation.x += look_speed * delta

	$CameraPivot.rotation.x = clamp(
		$CameraPivot.rotation.x,
		deg_to_rad(-60),
		deg_to_rad(60)
)
	move_and_slide()
