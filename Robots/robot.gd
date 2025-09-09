extends CharacterBody3D
class_name Robot


@export var SPEED = 2.5
@export var TURN_SPEED = 3
@export var field_centric = true
@export var mass := 10.0
@export var drag := 10.0


# Main accel vector
var acceleration := Vector3.ZERO
var initial_basis: Basis

var samples_in_range

func _ready() -> void:
	initial_basis = transform.basis

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta


	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("left", "right", "forward", "backward")
	if field_centric:
		move_field_centric(delta, input_dir)
	else:
		move_tank_drive(delta, input_dir)

	if Input.is_action_pressed("rotate_left"):
		rotation.y += TURN_SPEED * delta
	elif Input.is_action_pressed("rotate_right"):
		rotation.y -= TURN_SPEED * delta
	if Input.is_action_just_pressed("toggle_drive_mode"):
		field_centric = !field_centric
	
	move_and_slide()

func move_field_centric(delta: float, input_vector: Vector2) -> void:
	var field_velocity = Vector3(input_vector.x, 0, input_vector.y)
	#field_velocity = field_velocity.normalized()
	#do not normalize, this removes analog input. instead clamp to 1
	if field_velocity.length() > 1:
		field_velocity = field_velocity.normalized()
	var world_direction = initial_basis*-field_velocity
	if world_direction == Vector3.ZERO:
		velocity.x = move_toward(velocity.x, 0, drag*delta)
		velocity.z = move_toward(velocity.z, 0, drag*delta)
	else:
		velocity.x = world_direction.x * SPEED
		velocity.z = world_direction.z * SPEED

func move_tank_drive(delta, input_vector: Vector2) -> void:
	var direction := (transform.basis * Vector3(input_vector.x, 0, input_vector.y))
	if direction.length() > 1:
		direction = direction.normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, drag*delta)
		velocity.z = move_toward(velocity.z, 0, drag*delta)
