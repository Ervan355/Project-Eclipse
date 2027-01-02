extends Node
class_name EclipsePlayerLook

@export var player_body: Node3D
@export var camera_pivot: Node3D
@export_range(0.01, 2.0, 0.01) var sensitivity := 0.12
@export var invert_y := false
@export var pitch_limit := 85.0

var _pending_look := Vector2.ZERO
var _pitch := 0.0
var _look_touch_index := -1

func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		var touch := event as InputEventScreenTouch
		var screen_width := get_viewport().get_visible_rect().size.x
		if touch.pressed and touch.position.x >= screen_width * 0.48 and _look_touch_index == -1:
			_look_touch_index = touch.index
		elif not touch.pressed and touch.index == _look_touch_index:
			_look_touch_index = -1
	elif event is InputEventScreenDrag:
		var drag := event as InputEventScreenDrag
		if drag.index == _look_touch_index:
			add_look_delta(drag.relative)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		add_look_delta(event.relative)
	elif event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func add_look_delta(delta: Vector2) -> void:
	_pending_look += delta

func _process(_delta: float) -> void:
	if player_body == null or camera_pivot == null:
		_pending_look = Vector2.ZERO
		return
	player_body.rotate_y(deg_to_rad(-_pending_look.x * sensitivity))
	var y_sign := 1.0 if invert_y else -1.0
	_pitch = clampf(_pitch + _pending_look.y * sensitivity * y_sign, -pitch_limit, pitch_limit)
	camera_pivot.rotation.x = deg_to_rad(_pitch)
	_pending_look = Vector2.ZERO
