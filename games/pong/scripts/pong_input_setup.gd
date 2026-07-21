extends RefCounted


static func ensure_actions() -> void:
	_ensure_key_action("left_paddle_up", [KEY_W])
	_ensure_key_action("left_paddle_down", [KEY_S])
	_ensure_key_action("right_paddle_up", [KEY_UP])
	_ensure_key_action("right_paddle_down", [KEY_DOWN])
	_ensure_key_action("serve_ball", [KEY_SPACE, KEY_ENTER])
	_ensure_key_action("pause_match", [KEY_SPACE, KEY_ESCAPE])
	_ensure_key_action("restart_match", [KEY_R])


static func _ensure_key_action(action_name: StringName, keys: Array) -> void:
	if not InputMap.has_action(action_name):
		InputMap.add_action(action_name)

	if InputMap.action_get_events(action_name).size() > 0:
		return

	for key in keys:
		var event: InputEventKey = InputEventKey.new()
		event.physical_keycode = key
		InputMap.action_add_event(action_name, event)
