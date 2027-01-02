extends Node
class_name EclipseMobileControlRelay

@export var player: EclipsePlayerController
@export var look_controller: EclipsePlayerLook

func move_changed(value: Vector2) -> void:
	if player:
		player.set_mobile_move(value)

func sprint_changed(held: bool) -> void:
	if player:
		player.set_mobile_sprint(held)

func tactical_sprint_changed(held: bool) -> void:
	if player:
		player.set_mobile_tactical_sprint(held)

func crouch_changed(held: bool) -> void:
	if player:
		player.set_mobile_crouch(held)

func jump_pressed() -> void:
	if player:
		player.mobile_jump()

func slide_pressed() -> void:
	if player:
		player.mobile_slide()

func dive_pressed() -> void:
	if player:
		player.mobile_dive()

func look_dragged(delta: Vector2) -> void:
	if look_controller:
		look_controller.add_look_delta(delta)
