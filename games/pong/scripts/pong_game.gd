extends Node2D

const C = preload("res://scripts/pong_constants.gd")
const PongArenaView = preload("res://scripts/pong_arena_view.gd")
const PongHud = preload("res://scripts/pong_hud.gd")
const PongInputSetup = preload("res://scripts/pong_input_setup.gd")
const PongMatchModel = preload("res://scripts/pong_match_model.gd")
const PongMenu = preload("res://scripts/pong_menu.gd")

var state: int = C.GameState.TITLE
var match_model = PongMatchModel.new()
var arena_view
var hud
var menu


func _ready() -> void:
	randomize()
	PongInputSetup.ensure_actions()
	_create_children()
	_connect_menu()
	_show_title()
	set_process(true)
	set_physics_process(true)


func _process(_delta: float) -> void:
	_sync_view()


func _physics_process(delta: float) -> void:
	if state != C.GameState.PLAYING:
		return

	var events = match_model.update(delta, _left_axis(), _right_axis())
	for event in events:
		if event is Dictionary:
			_handle_match_event(event)

	_sync_view()


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("serve_ball") and state == C.GameState.SERVE:
		_serve_ball()
		get_viewport().set_input_as_handled()
		return

	if event.is_action_pressed("pause_match"):
		if state == C.GameState.PLAYING or state == C.GameState.SERVE:
			_show_pause()
		elif state == C.GameState.PAUSED:
			_resume_match()
		get_viewport().set_input_as_handled()

	if event.is_action_pressed("restart_match"):
		if state == C.GameState.PLAYING or state == C.GameState.SERVE or state == C.GameState.PAUSED or state == C.GameState.WIN:
			_start_match()
			get_viewport().set_input_as_handled()


func _create_children() -> void:
	arena_view = PongArenaView.new()
	add_child(arena_view)

	hud = PongHud.new()
	add_child(hud)
	hud.build()

	menu = PongMenu.new()
	add_child(menu)
	menu.build()


func _connect_menu() -> void:
	menu.start_requested.connect(_start_match)
	menu.settings_requested.connect(_show_settings)
	menu.title_requested.connect(_show_title)
	menu.resume_requested.connect(_resume_match)
	menu.restart_requested.connect(_start_match)
	menu.quit_requested.connect(_quit_game)
	menu.toggle_mode_requested.connect(_toggle_mode)
	menu.cycle_score_limit_requested.connect(_cycle_score_limit)


func _handle_match_event(event: Dictionary) -> void:
	var event_type: String = str(event.get("type", ""))
	if event_type == "paddle_hit" or event_type == "wall_hit":
		arena_view.trigger_hit_flash()
	elif event_type == "score":
		var score_side: int = int(event.get("side", C.SIDE_LEFT))
		arena_view.trigger_score_flash(score_side)
		state = C.GameState.SERVE
	elif event_type == "win":
		var win_side: int = int(event.get("side", C.SIDE_LEFT))
		arena_view.trigger_score_flash(win_side)
		_show_win()


func _show_title() -> void:
	state = C.GameState.TITLE
	match_model.reset_match()
	menu.show_title()
	_sync_view()


func _show_settings() -> void:
	state = C.GameState.SETTINGS
	menu.show_settings(match_model)
	_sync_view()


func _show_pause() -> void:
	state = C.GameState.PAUSED
	menu.show_pause()
	_sync_view()


func _show_win() -> void:
	state = C.GameState.WIN
	menu.show_win(match_model)
	_sync_view()


func _start_match() -> void:
	match_model.reset_match()
	state = C.GameState.SERVE
	menu.hide_menu()
	_sync_view()


func _serve_ball() -> void:
	match_model.serve()
	state = C.GameState.PLAYING
	menu.hide_menu()
	_sync_view()


func _resume_match() -> void:
	state = C.GameState.SERVE if match_model.is_waiting_for_serve() else C.GameState.PLAYING
	menu.hide_menu()
	_sync_view()


func _toggle_mode() -> void:
	match_model.toggle_mode()
	_show_settings()


func _cycle_score_limit() -> void:
	match_model.cycle_score_limit()
	_show_settings()


func _quit_game() -> void:
	get_tree().quit()


func _sync_view() -> void:
	arena_view.apply_match(match_model)
	hud.update_view(state, match_model)


func _left_axis() -> float:
	return Input.get_action_strength("left_paddle_down") - Input.get_action_strength("left_paddle_up")


func _right_axis() -> float:
	return Input.get_action_strength("right_paddle_down") - Input.get_action_strength("right_paddle_up")
