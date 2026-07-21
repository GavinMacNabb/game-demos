extends CanvasLayer

signal start_requested
signal settings_requested
signal title_requested
signal resume_requested
signal restart_requested
signal quit_requested
signal toggle_mode_requested
signal cycle_score_limit_requested

const C = preload("res://scripts/pong_constants.gd")

var menu_root: Control


func build() -> void:
	layer = 5
	menu_root = Control.new()
	menu_root.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(menu_root)


func hide_menu() -> void:
	menu_root.visible = false
	_clear_menu()


func show_title() -> void:
	_clear_menu()
	menu_root.visible = true

	var panel: VBoxContainer = _make_menu_panel()
	var title: Label = _make_title("PONG")
	var subtitle: Label = _make_label("Retro vector table tennis")
	var start_button: Button = _make_button("Start Match", func(): start_requested.emit())
	var settings_button: Button = _make_button("Settings", func(): settings_requested.emit())
	var quit_button: Button = _make_button("Quit", func(): quit_requested.emit())

	panel.add_child(title)
	panel.add_child(subtitle)
	panel.add_child(start_button)
	panel.add_child(settings_button)
	panel.add_child(quit_button)
	start_button.call_deferred("grab_focus")


func show_settings(match_model) -> void:
	_clear_menu()
	menu_root.visible = true

	var panel: VBoxContainer = _make_menu_panel()
	var title: Label = _make_title("SETTINGS")
	var mode_button: Button = _make_button(str(match_model.mode_button_text()), func(): toggle_mode_requested.emit())
	var score_button: Button = _make_button(str(match_model.score_limit_text()), func(): cycle_score_limit_requested.emit())
	var start_button: Button = _make_button("Start Match", func(): start_requested.emit())
	var back_button: Button = _make_button("Back", func(): title_requested.emit())

	panel.add_child(title)
	panel.add_child(mode_button)
	panel.add_child(score_button)
	panel.add_child(start_button)
	panel.add_child(back_button)
	mode_button.call_deferred("grab_focus")


func show_pause() -> void:
	_clear_menu()
	menu_root.visible = true

	var panel: VBoxContainer = _make_menu_panel()
	var title: Label = _make_title("PAUSED")
	var resume_button: Button = _make_button("Resume", func(): resume_requested.emit())
	var restart_button: Button = _make_button("Restart Match", func(): restart_requested.emit())
	var settings_button: Button = _make_button("Settings", func(): settings_requested.emit())
	var title_button: Button = _make_button("Title", func(): title_requested.emit())

	panel.add_child(title)
	panel.add_child(resume_button)
	panel.add_child(restart_button)
	panel.add_child(settings_button)
	panel.add_child(title_button)
	resume_button.call_deferred("grab_focus")


func show_win(match_model) -> void:
	_clear_menu()
	menu_root.visible = true

	var panel: VBoxContainer = _make_menu_panel()
	var winner_name: String = "Left Player"
	if int(match_model.winner_side) != C.SIDE_LEFT:
		winner_name = str(match_model.right_player_name())
	var title: Label = _make_title("%s Wins" % winner_name)
	var summary: Label = _make_label("Final score %d : %d" % [int(match_model.left_score), int(match_model.right_score)])
	var rematch_button: Button = _make_button("Rematch", func(): start_requested.emit())
	var settings_button: Button = _make_button("Settings", func(): settings_requested.emit())
	var title_button: Button = _make_button("Title", func(): title_requested.emit())

	panel.add_child(title)
	panel.add_child(summary)
	panel.add_child(rematch_button)
	panel.add_child(settings_button)
	panel.add_child(title_button)
	rematch_button.call_deferred("grab_focus")


func _clear_menu() -> void:
	for child in menu_root.get_children():
		child.queue_free()


func _make_menu_panel() -> VBoxContainer:
	var dimmer: ColorRect = ColorRect.new()
	dimmer.color = Color(0.0, 0.0, 0.0, 0.62)
	dimmer.set_anchors_preset(Control.PRESET_FULL_RECT)
	menu_root.add_child(dimmer)

	var center: CenterContainer = CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	menu_root.add_child(center)

	var panel: VBoxContainer = VBoxContainer.new()
	panel.custom_minimum_size = Vector2(360.0, 0.0)
	panel.alignment = BoxContainer.ALIGNMENT_CENTER
	panel.add_theme_constant_override("separation", 14)
	center.add_child(panel)
	return panel


func _make_title(text: String) -> Label:
	var label: Label = Label.new()
	label.text = text
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_color_override("font_color", C.COLOR_PRIMARY)
	label.add_theme_font_size_override("font_size", 48)
	return label


func _make_label(text: String) -> Label:
	var label: Label = Label.new()
	label.text = text
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_color_override("font_color", C.COLOR_PRIMARY)
	label.add_theme_font_size_override("font_size", 18)
	return label


func _make_button(text: String, callback: Callable) -> Button:
	var button: Button = Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(320.0, 44.0)
	button.focus_mode = Control.FOCUS_ALL
	button.pressed.connect(callback)
	button.add_theme_color_override("font_color", C.COLOR_PRIMARY)
	button.add_theme_color_override("font_focus_color", C.COLOR_ACCENT)
	button.add_theme_color_override("font_hover_color", C.COLOR_ACCENT)
	button.add_theme_font_size_override("font_size", 20)

	var normal: StyleBoxFlat = _make_button_style(Color(0.0, 0.0, 0.0, 0.4), C.COLOR_PRIMARY)
	var focus: StyleBoxFlat = _make_button_style(Color(0.0, 0.18, 0.22, 0.75), C.COLOR_ACCENT)
	button.add_theme_stylebox_override("normal", normal)
	button.add_theme_stylebox_override("hover", focus)
	button.add_theme_stylebox_override("focus", focus)
	button.add_theme_stylebox_override("pressed", focus)
	return button


func _make_button_style(background: Color, border: Color) -> StyleBoxFlat:
	var style: StyleBoxFlat = StyleBoxFlat.new()
	style.bg_color = background
	style.border_color = border
	style.set_border_width_all(2)
	style.set_corner_radius_all(0)
	style.content_margin_left = 12.0
	style.content_margin_right = 12.0
	style.content_margin_top = 8.0
	style.content_margin_bottom = 8.0
	return style
