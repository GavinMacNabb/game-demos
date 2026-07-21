extends Node2D

const C = preload("res://scripts/pong_constants.gd")

var left_paddle_y: float = C.ARENA_SIZE.y * 0.5
var right_paddle_y: float = C.ARENA_SIZE.y * 0.5
var ball_position = C.ARENA_SIZE * 0.5
var hit_flash_timer: float = 0.0
var score_flash_timer: float = 0.0
var scored_side: int = C.SIDE_LEFT


func _process(delta: float) -> void:
	hit_flash_timer = maxf(0.0, hit_flash_timer - delta)
	score_flash_timer = maxf(0.0, score_flash_timer - delta)
	queue_redraw()


func apply_match(match_model) -> void:
	left_paddle_y = float(match_model.left_paddle_y)
	right_paddle_y = float(match_model.right_paddle_y)
	ball_position = match_model.ball_position


func trigger_hit_flash() -> void:
	hit_flash_timer = 0.12


func trigger_score_flash(side: int) -> void:
	scored_side = side
	score_flash_timer = 0.35


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, get_viewport_rect().size), C.COLOR_BACKGROUND)

	var arena: Rect2 = _arena_rect()
	draw_rect(arena, C.COLOR_PRIMARY, false, 2.0)
	_draw_center_line(arena)

	if score_flash_timer > 0.0:
		var alpha: float = score_flash_timer / 0.35
		var flash_width: float = 8.0
		var x: float = arena.position.x if scored_side == C.SIDE_LEFT else arena.end.x - flash_width
		draw_rect(Rect2(Vector2(x, arena.position.y), Vector2(flash_width, arena.size.y)), Color(C.COLOR_ACCENT, alpha))

	_draw_paddle(left_paddle_y, C.SIDE_LEFT)
	_draw_paddle(right_paddle_y, C.SIDE_RIGHT)
	_draw_ball()


func _draw_center_line(arena: Rect2) -> void:
	var dash_height: float = 18.0
	var gap: float = 16.0
	var x: float = arena.position.x + arena.size.x * 0.5
	var y: float = arena.position.y + 14.0
	while y < arena.end.y - 14.0:
		draw_line(Vector2(x, y), Vector2(x, minf(y + dash_height, arena.end.y - 14.0)), C.COLOR_DIM, 2.0)
		y += dash_height + gap


func _draw_paddle(paddle_y: float, side: int) -> void:
	var scale: float = _arena_scale()
	var paddle_position: Vector2 = Vector2(C.PADDLE_MARGIN if side == C.SIDE_LEFT else C.ARENA_SIZE.x - C.PADDLE_MARGIN, paddle_y)
	var top_left: Vector2 = _to_screen(paddle_position - C.PADDLE_SIZE * 0.5)
	var color: Color = C.COLOR_ACCENT if hit_flash_timer > 0.0 else C.COLOR_PRIMARY
	draw_rect(Rect2(top_left, C.PADDLE_SIZE * scale), color)


func _draw_ball() -> void:
	var scale: float = _arena_scale()
	var radius: float = C.BALL_RADIUS * scale
	var color: Color = C.COLOR_ACCENT if hit_flash_timer > 0.0 else C.COLOR_PRIMARY
	draw_circle(_to_screen(ball_position), radius, color)


func _arena_rect() -> Rect2:
	var viewport_size: Vector2 = get_viewport_rect().size
	var available: Vector2 = viewport_size - Vector2(80.0, 96.0)
	var scale: float = minf(available.x / C.ARENA_SIZE.x, available.y / C.ARENA_SIZE.y)
	var size: Vector2 = C.ARENA_SIZE * scale
	var position: Vector2 = (viewport_size - size) * 0.5 + Vector2(0.0, 28.0)
	return Rect2(position, size)


func _arena_scale() -> float:
	return _arena_rect().size.x / C.ARENA_SIZE.x


func _to_screen(point: Vector2) -> Vector2:
	var arena: Rect2 = _arena_rect()
	return arena.position + point * _arena_scale()
