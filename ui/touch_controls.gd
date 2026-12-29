class_name TouchControls
extends Control

const JOYSTICK_RADIUS := 74.0
const CAMERA_SENSITIVITY := 1.0

var movement_vector := Vector2.ZERO
var sprint_pressed := false
var _jump_requested := false
var _joystick_finger := -1
var _camera_finger := -1
var _sprint_finger := -1
var _joystick_origin := Vector2.ZERO
var _joystick_position := Vector2.ZERO
var _camera_delta := Vector2.ZERO

func _input(event: InputEvent) -> void:
	var screen_size := get_viewport_rect().size
	if event is InputEventScreenTouch:
		if event.pressed:
			_handle_touch_start(event.index, event.position, screen_size)
		else:
			_handle_touch_end(event.index)
	elif event is InputEventScreenDrag:
		if event.index == _joystick_finger:
			_update_joystick(event.position)
		elif event.index == _camera_finger:
			_camera_delta += event.relative * CAMERA_SENSITIVITY
	queue_redraw()

func _handle_touch_start(index: int, position: Vector2, screen_size: Vector2) -> void:
	if position.x < screen_size.x * 0.45 and position.y > screen_size.y * 0.48:
		if _joystick_finger == -1:
			_joystick_finger = index
			_joystick_origin = position
			_joystick_position = position
			_update_joystick(position)
	elif position.x > screen_size.x * 0.76 and position.y > screen_size.y * 0.68:
		if position.y > screen_size.y * 0.84 and _sprint_finger == -1:
			_sprint_finger = index
			sprint_pressed = true
		else:
			_jump_requested = true
	elif position.x >= screen_size.x * 0.45 and _camera_finger == -1:
		_camera_finger = index

func _handle_touch_end(index: int) -> void:
	if index == _joystick_finger:
		_joystick_finger = -1
		movement_vector = Vector2.ZERO
		_joystick_position = Vector2.ZERO
	if index == _camera_finger:
		_camera_finger = -1
	if index == _sprint_finger:
		_sprint_finger = -1
		sprint_pressed = false

func _update_joystick(position: Vector2) -> void:
	var offset := position - _joystick_origin
	if offset.length() > JOYSTICK_RADIUS:
		offset = offset.normalized() * JOYSTICK_RADIUS
	_joystick_position = _joystick_origin + offset
	movement_vector = offset / JOYSTICK_RADIUS

func consume_jump() -> bool:
	var requested := _jump_requested
	_jump_requested = false
	return requested

func consume_camera_delta() -> Vector2:
	var delta := _camera_delta
	_camera_delta = Vector2.ZERO
	return delta

func _draw() -> void:
	var screen_size := get_viewport_rect().size
	var base_position := _joystick_origin if _joystick_finger != -1 else Vector2(120.0, screen_size.y - 135.0)
	var knob_position := _joystick_position if _joystick_finger != -1 else base_position
	draw_circle(base_position, JOYSTICK_RADIUS, Color(0.08, 0.1, 0.12, 0.28))
	draw_arc(base_position, JOYSTICK_RADIUS, 0.0, TAU, 48, Color(1, 1, 1, 0.55), 3.0)
	draw_circle(knob_position, 30.0, Color(0.85, 0.9, 1, 0.62))
	var font := get_theme_default_font()
	if font:
		draw_string(font, Vector2(screen_size.x - 150.0, screen_size.y - 90.0), "CORRER", HORIZONTAL_ALIGNMENT_CENTER, 90.0, 16, Color.WHITE)
		draw_string(font, Vector2(screen_size.x - 74.0, screen_size.y - 165.0), "PULAR", HORIZONTAL_ALIGNMENT_CENTER, 74.0, 16, Color.WHITE)
