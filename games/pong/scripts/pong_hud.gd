extends CanvasLayer

const C = preload("res://scripts/pong_constants.gd")

var hud_root: Control
var score_label: Label
var mode_label: Label
var message_label: Label


func build() -> void:
	hud_root = Control.new()
	hud_root.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(hud_root)

	score_label = _make_hud_label(42)
	score_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	score_label.set_anchors_preset(Control.PRESET_TOP_WIDE)
	score_label.offset_top = 18.0
	score_label.offset_bottom = 76.0
	hud_root.add_child(score_label)

	mode_label = _make_hud_label(18)
	mode_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	mode_label.set_anchors_preset(Control.PRESET_TOP_WIDE)
	mode_label.offset_top = 74.0
	mode_label.offset_bottom = 108.0
	hud_root.add_child(mode_label)

	message_label = _make_hud_label(22)
	message_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	message_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	message_label.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	message_label.offset_top = -86.0
	message_label.offset_bottom = -32.0
	hud_root.add_child(message_label)


func update_view(state: int, match_model) -> void:
	hud_root.visible = state != C.GameState.TITLE and state != C.GameState.SETTINGS
	score_label.text = "%d : %d" % [int(match_model.left_score), int(match_model.right_score)]
	mode_label.text = "%s / Race to %d" % [str(match_model.mode_text()), int(match_model.score_limit)]

	if state == C.GameState.SERVE:
		message_label.text = "%s serves - press Space" % str(match_model.serving_name())
	elif state == C.GameState.PLAYING:
		message_label.text = "Space pauses / R restarts"
	elif state == C.GameState.PAUSED:
		message_label.text = "Paused"
	else:
		message_label.text = ""


func _make_hud_label(font_size: int) -> Label:
	var label: Label = Label.new()
	label.add_theme_color_override("font_color", C.COLOR_PRIMARY)
	label.add_theme_font_size_override("font_size", font_size)
	return label
