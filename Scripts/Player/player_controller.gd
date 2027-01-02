extends CharacterBody3D
class_name EclipsePlayerController

@export_group("Movement")
@export var walk_speed := 4.2
@export var sprint_speed := 6.5
@export var tactical_sprint_speed := 7.8
@export var crouch_speed := 2.2
@export var acceleration := 18.0
@export var air_control := 0.45
@export var jump_velocity := 5.0
@export var gravity := 24.0

@export_group("Slide and Dive")
@export var slide_speed := 9.0
@export var slide_duration := 0.75
@export var slide_cooldown := 0.35
@export var dive_speed := 8.5
@export var dive_duration := 0.55

@export_group("Camera")
@export var normal_fov := 82.0
@export var sprint_fov := 90.0
@export var fov_lerp_speed := 8.0

@onready var camera_pivot: Node3D = $CameraPivot
@onready var player_camera: Camera3D = $CameraPivot/Camera3D
@onready var collision_shape: CollisionShape3D = $CollisionShape3D

var mobile_move_input := Vector2.ZERO
var mobile_sprint := false
var mobile_tactical_sprint := false
var mobile_crouch := false
var slide_timer := 0.0
var dive_timer := 0.0
var slide_cooldown_timer := 0.0
var is_sliding := false
var is_diving := false
var _action_direction := Vector3.FORWARD
var _standing_height := 1.8

func _ready() -> void:
	_standing_height = (collision_shape.shape as CapsuleShape3D).height
	if not OS.has_feature("mobile"):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _physics_process(delta: float) -> void:
	_update_action_timers(delta)
	var input_2d := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	if mobile_move_input.length() > 0.05:
		input_2d = mobile_move_input
	var local_direction := Vector3(input_2d.x, 0.0, input_2d.y)
	var wish_direction := (global_transform.basis * local_direction).normalized()

	if Input.is_action_just_pressed("slide"):
		request_slide()
	if Input.is_action_just_pressed("dive"):
		request_dive()

	if is_sliding or is_diving:
		var action_speed := slide_speed if is_sliding else dive_speed
		velocity.x = move_toward(velocity.x, _action_direction.x * action_speed, acceleration * 0.35 * delta)
		velocity.z = move_toward(velocity.z, _action_direction.z * action_speed, acceleration * 0.35 * delta)
	else:
		var sprinting := Input.is_action_pressed("sprint") or mobile_sprint
		var tactical := Input.is_action_pressed("tactical_sprint") or mobile_tactical_sprint
		var crouching := Input.is_action_pressed("crouch") or mobile_crouch
		var target_speed := crouch_speed if crouching else tactical_sprint_speed if tactical else sprint_speed if sprinting else walk_speed
		var target_velocity := wish_direction * target_speed
		var control := 1.0 if is_on_floor() else air_control
		velocity.x = move_toward(velocity.x, target_velocity.x, acceleration * control * delta)
		velocity.z = move_toward(velocity.z, target_velocity.z, acceleration * control * delta)

	if is_diving:
		# A ground dive is horizontal only. Never allow an upward velocity.
		velocity.y = -0.5 if is_on_floor() else minf(velocity.y - gravity * delta, 0.0)
	elif not is_on_floor():
		velocity.y -= gravity * delta
	elif velocity.y < 0.0:
		velocity.y = -0.5

	if Input.is_action_just_pressed("jump") and is_on_floor() and not is_sliding and not is_diving:
		velocity.y = jump_velocity

	move_and_slide()
	_update_camera(delta)

func _update_action_timers(delta: float) -> void:
	slide_cooldown_timer = maxf(0.0, slide_cooldown_timer - delta)
	if is_sliding:
		slide_timer -= delta
		if slide_timer <= 0.0:
			_end_low_profile_move()
	if is_diving:
		dive_timer -= delta
		if dive_timer <= 0.0:
			_end_low_profile_move()

func request_slide() -> void:
	if not is_on_floor() or is_sliding or is_diving or slide_cooldown_timer > 0.0:
		return
	_begin_low_profile_move(true)

func request_dive() -> void:
	if not is_on_floor() or is_sliding or is_diving:
		return
	_begin_low_profile_move(false)

func _begin_low_profile_move(sliding: bool) -> void:
	_action_direction = Vector3(velocity.x, 0.0, velocity.z).normalized()
	if _action_direction.length_squared() < 0.01:
		_action_direction = -global_transform.basis.z
	is_sliding = sliding
	is_diving = not sliding
	if sliding:
		slide_timer = slide_duration
		slide_cooldown_timer = slide_cooldown
		velocity.x = _action_direction.x * slide_speed
		velocity.z = _action_direction.z * slide_speed
	else:
		dive_timer = dive_duration
		velocity.y = -0.5
		velocity.x = _action_direction.x * dive_speed
		velocity.z = _action_direction.z * dive_speed
	# Keep the full capsule during a dive to avoid mobile physics instability.
	if sliding:
		_set_capsule_height(_standing_height * 0.55)

func _end_low_profile_move() -> void:
	is_sliding = false
	is_diving = false
	_set_capsule_height(_standing_height)

func _set_capsule_height(value: float) -> void:
	var capsule := collision_shape.shape as CapsuleShape3D
	if capsule:
		capsule.height = value
		collision_shape.position.y = (value - _standing_height) * 0.5

func _update_camera(delta: float) -> void:
	var fast_move := Input.is_action_pressed("sprint") or Input.is_action_pressed("tactical_sprint") or mobile_sprint or mobile_tactical_sprint or is_sliding
	var target_fov := sprint_fov if fast_move else normal_fov
	player_camera.fov = lerpf(player_camera.fov, target_fov, fov_lerp_speed * delta)

func set_mobile_move(value: Vector2) -> void:
	mobile_move_input = value.limit_length(1.0)

func set_mobile_sprint(held: bool) -> void:
	mobile_sprint = held

func set_mobile_tactical_sprint(held: bool) -> void:
	mobile_tactical_sprint = held

func set_mobile_crouch(held: bool) -> void:
	mobile_crouch = held

func mobile_jump() -> void:
	if is_on_floor() and not is_sliding and not is_diving:
		velocity.y = jump_velocity

func mobile_slide() -> void:
	request_slide()

func mobile_dive() -> void:
	request_dive()
