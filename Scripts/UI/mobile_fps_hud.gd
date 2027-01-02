extends Control
class_name EclipseMobileFPSHUD

@export var player_path: NodePath = ^"../Player"
@export var look_controller_path: NodePath = ^"../Player/PlayerLook"

const JOYSTICK_RADIUS := 82.0
const BUTTON_SIZE := Vector2(104.0, 72.0)

var _player: EclipsePlayerController
var _look: EclipsePlayerLook
var _move_touch := -1
var _look_touch := -1
var _joystick_center := Vector2.ZERO
var _joystick_vector := Vector2.ZERO
var _buttons: Dictionary = {}

func _ready() -> void:
	_player = get_node_or_null(player_path) as EclipsePlayerController
	_look = get_node_or_null(look_controller_path) as EclipsePlayerLook
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	anchors_preset = Control.PRESET_FULL_RECT
	offset_left = 0.0
	offset_top = 0.0
	offset_right = 0.0
	offset_bottom = 0.0
	_create_buttons()
	_update_layout()

func _notification(what: int) -> void:
	if what == NOTIFICATION_RESIZED:
		_update_layout()

func _create_buttons() -> void:
	_add_button("JUMP", "jump", Vector2(-145, -305))
	_add_button("SPRINT", "sprint", Vector2(-270, -305))
	_add_button("TACTICAL", "tactical", Vector2(-395, -305))
	_add_button("SLIDE", "slide", Vector2(-270, -180))
	_add_button("DIVE", "dive", Vector2(-145, -180))
	_add_button("CROUCH", "crouch", Vector2(-395, -180))

func _add_button(label: String, action: String, bottom_right_offset: Vector2) -> void:
	var button := Button.new()
	button.name = action.capitalize() + "Button"
	button.text = label
	button.custom_minimum_size = BUTTON_SIZE
	button.size = BUTTON_SIZE
	button.add_theme_font_size_override("font_size", 15)
	button.add_theme_color_override("font_color", Color(1, 1, 1, 1))
	button.add_theme_color_override("font_hover_color", Color(1, 1, 1, 1))
	button.add_theme_color_override("font_pressed_color", Color(1, 1, 1, 1))
	button.add_theme_stylebox_override("normal", _make_button_style(Color(0.06, 0.08, 0.11, 0.72)))
	button.add_theme_stylebox_override("hover", _make_button_style(Color(0.12, 0.16, 0.2, 0.82)))
	button.add_theme_stylebox_override("pressed", _make_button_style(Color(0.22, 0.34, 0.42, 0.9)))
	button.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(button)
	button.button_down.connect(_on_button_down.bind(action))
	button.button_up.connect(_on_button_up.bind(action))
	_buttons[action] = {"node": button, "offset": bottom_right_offset}

func _make_button_style(fill: Color) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = fill
	style.corner_radius_top_left = 14
	style.corner_radius_top_right = 14
	style.corner_radius_bottom_left = 14
	style.corner_radius_bottom_right = 14
	style.border_width_left = 1
	style.border_width_top = 1
	style.border_width_right = 1
	style.border_width_bottom = 1
	style.border_color = Color(0.75, 0.85, 0.92, 0.45)
	return style

func _update_layout() -> void:
	var view_size := get_viewport_rect().size
	_joystick_center = Vector2(150.0, view_size.y - 160.0)
	for action in _buttons:
		var entry: Dictionary = _buttons[action]
		var button := entry["node"] as Button
		button.position = view_size + entry["offset"] - BUTTON_SIZE
	queue_redraw()

func _draw() -> void:
	if _move_touch != -1:
		draw_circle(_joystick_center, JOYSTICK_RADIUS, Color(0.12, 0.16, 0.2, 0.38))
		draw_arc(_joystick_center, JOYSTICK_RADIUS, 0.0, TAU, 48, Color(0.85, 0.92, 1.0, 0.6), 3.0)
		draw_circle(_joystick_center + _joystick_vector * JOYSTICK_RADIUS, 31.0, Color(0.78, 0.86, 0.94, 0.72))

func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		var touch := event as InputEventScreenTouch
		if touch.pressed:
			if touch.position.x < get_viewport_rect().size.x * 0.48 and _move_touch == -1:
				_move_touch = touch.index
				_update_joystick(touch.position)
			elif _look_touch == -1 and not _is_button_point(touch.position):
				_look_touch = touch.index
		else:
			if touch.index == _move_touch:
				_move_touch = -1
				_joystick_vector = Vector2.ZERO
				if _player:
					_player.set_mobile_move(Vector2.ZERO)
				queue_redraw()
			if touch.index == _look_touch:
				_look_touch = -1
	elif event is InputEventScreenDrag:
		var drag := event as InputEventScreenDrag
		if drag.index == _move_touch:
			_update_joystick(drag.position)
		elif drag.index == _look_touch and _look:
			_look.add_look_delta(drag.relative)

func _update_joystick(screen_position: Vector2) -> void:
	_joystick_vector = ((screen_position - _joystick_center) / JOYSTICK_RADIUS).limit_length(1.0)
	if _player:
		_player.set_mobile_move(_joystick_vector)
	queue_redraw()

func _is_button_point(point: Vector2) -> bool:
	for entry in _buttons.values():
		var button := entry["node"] as Button
		if Rect2(button.global_position, button.size).has_point(point):
			return true
	return false

func _on_button_down(action: String) -> void:
	if not _player:
		return
	match action:
		"sprint": _player.set_mobile_sprint(true)
		"tactical": _player.set_mobile_tactical_sprint(true)
		"crouch": _player.set_mobile_crouch(true)
		"jump": _player.mobile_jump()
		"slide": _player.mobile_slide()
		"dive": _player.mobile_dive()

func _on_button_up(action: String) -> void:
	if not _player:
		return
	match action:
		"sprint": _player.set_mobile_sprint(false)
		"tactical": _player.set_mobile_tactical_sprint(false)
		"crouch": _player.set_mobile_crouch(false)
