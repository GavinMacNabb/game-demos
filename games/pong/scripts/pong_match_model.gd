extends RefCounted

const C = preload("res://scripts/pong_constants.gd")

var one_player_vs_ai: bool = false
var score_limit_index: int = 1
var score_limit: int = C.SCORE_LIMITS[score_limit_index]

var left_score: int = 0
var right_score: int = 0
var winner_side: int = C.SIDE_LEFT
var serving_side: int = C.SIDE_LEFT
var rally_hits: int = 0

var left_paddle_y: float = C.ARENA_SIZE.y * 0.5
var right_paddle_y: float = C.ARENA_SIZE.y * 0.5
var ball_position: Vector2 = C.ARENA_SIZE * 0.5
var ball_velocity: Vector2 = Vector2.ZERO

var ai_target_y: float = C.ARENA_SIZE.y * 0.5
var ai_reaction_timer: float = 0.0


func reset_match() -> void:
	score_limit = C.SCORE_LIMITS[score_limit_index]
	left_score = 0
	right_score = 0
	winner_side = C.SIDE_LEFT
	serving_side = C.SIDE_LEFT
	left_paddle_y = C.ARENA_SIZE.y * 0.5
	right_paddle_y = C.ARENA_SIZE.y * 0.5
	reset_for_serve()


func reset_for_serve() -> void:
	rally_hits = 0
	ball_velocity = Vector2.ZERO
	left_paddle_y = _clamp_paddle(left_paddle_y)
	right_paddle_y = _clamp_paddle(right_paddle_y)
	if serving_side == C.SIDE_LEFT:
		ball_position = Vector2(C.PADDLE_MARGIN + 42.0, left_paddle_y)
	else:
		ball_position = Vector2(C.ARENA_SIZE.x - C.PADDLE_MARGIN - 42.0, right_paddle_y)
	ai_target_y = right_paddle_y
	ai_reaction_timer = 0.0


func serve() -> void:
	var direction_x: float = 1.0 if serving_side == C.SIDE_LEFT else -1.0
	var angle: float = randf_range(-0.28, 0.28)
	ball_velocity = Vector2(cos(angle) * direction_x, sin(angle)) * C.BALL_BASE_SPEED


func update(delta: float, left_axis: float, right_axis: float) -> Array[Dictionary]:
	var events: Array[Dictionary] = []
	_update_paddles(delta, left_axis, right_axis)
	_update_ball(delta, events)
	return events


func toggle_mode() -> void:
	one_player_vs_ai = not one_player_vs_ai


func cycle_score_limit() -> void:
	score_limit_index = (score_limit_index + 1) % C.SCORE_LIMITS.size()
	score_limit = C.SCORE_LIMITS[score_limit_index]


func is_waiting_for_serve() -> bool:
	return ball_velocity == Vector2.ZERO


func right_player_name() -> String:
	return C.right_player_name(one_player_vs_ai)


func serving_name() -> String:
	if serving_side == C.SIDE_LEFT:
		return "Left Player"
	return right_player_name()


func mode_text() -> String:
	return C.mode_text(one_player_vs_ai)


func score_limit_text() -> String:
	return "Score Limit: %d" % C.SCORE_LIMITS[score_limit_index]


func mode_button_text() -> String:
	return "Mode: %s" % mode_text()


func _update_paddles(delta: float, left_axis: float, right_axis: float) -> void:
	left_paddle_y = _clamp_paddle(left_paddle_y + left_axis * C.PADDLE_SPEED * delta)

	if one_player_vs_ai:
		_update_ai(delta)
	else:
		right_paddle_y = _clamp_paddle(right_paddle_y + right_axis * C.PADDLE_SPEED * delta)


func _update_ai(delta: float) -> void:
	var player_lead: float = maxf(0.0, float(left_score - right_score))
	var skill: float = clampf(0.52 + float(rally_hits) * 0.035 + player_lead * 0.08, 0.52, 0.92)
	ai_reaction_timer -= delta

	if ai_reaction_timer <= 0.0:
		ai_reaction_timer = lerpf(0.22, 0.08, skill)
		var target: float = ball_position.y if ball_velocity.x > 0.0 else C.ARENA_SIZE.y * 0.5
		var prediction_error: float = lerpf(92.0, 18.0, skill)
		ai_target_y = target + randf_range(-prediction_error, prediction_error)

	var ai_speed: float = lerpf(260.0, 430.0, skill)
	right_paddle_y = _clamp_paddle(move_toward(right_paddle_y, ai_target_y, ai_speed * delta))


func _update_ball(delta: float, events: Array[Dictionary]) -> void:
	ball_position += ball_velocity * delta

	if ball_position.y <= C.BALL_RADIUS:
		ball_position.y = C.BALL_RADIUS
		ball_velocity.y = absf(ball_velocity.y)
		events.append({"type": "wall_hit"})
	elif ball_position.y >= C.ARENA_SIZE.y - C.BALL_RADIUS:
		ball_position.y = C.ARENA_SIZE.y - C.BALL_RADIUS
		ball_velocity.y = -absf(ball_velocity.y)
		events.append({"type": "wall_hit"})

	_check_paddle_collision(C.SIDE_LEFT, events)
	_check_paddle_collision(C.SIDE_RIGHT, events)

	if ball_position.x < -C.BALL_RADIUS:
		_award_point(C.SIDE_RIGHT, events)
	elif ball_position.x > C.ARENA_SIZE.x + C.BALL_RADIUS:
		_award_point(C.SIDE_LEFT, events)


func _check_paddle_collision(side: int, events: Array[Dictionary]) -> void:
	if side == C.SIDE_LEFT and ball_velocity.x >= 0.0:
		return
	if side == C.SIDE_RIGHT and ball_velocity.x <= 0.0:
		return

	var paddle_y: float = left_paddle_y if side == C.SIDE_LEFT else right_paddle_y
	var paddle_x: float = C.PADDLE_MARGIN if side == C.SIDE_LEFT else C.ARENA_SIZE.x - C.PADDLE_MARGIN
	var paddle_rect: Rect2 = Rect2(Vector2(paddle_x, paddle_y) - C.PADDLE_SIZE * 0.5, C.PADDLE_SIZE)
	var ball_rect: Rect2 = Rect2(ball_position - Vector2.ONE * C.BALL_RADIUS, Vector2.ONE * C.BALL_RADIUS * 2.0)

	if not paddle_rect.intersects(ball_rect):
		return

	var relative_hit: float = clampf((ball_position.y - paddle_y) / (C.PADDLE_SIZE.y * 0.5), -1.0, 1.0)
	var angle: float = relative_hit * C.MAX_BOUNCE_ANGLE
	rally_hits += 1

	var speed: float = minf(C.BALL_MAX_SPEED, C.BALL_BASE_SPEED + float(rally_hits) * C.BALL_SPEED_STEP)
	var direction_x: float = 1.0 if side == C.SIDE_LEFT else -1.0
	ball_velocity = Vector2(cos(angle) * direction_x, sin(angle)) * speed
	ball_position.x = paddle_rect.end.x + C.BALL_RADIUS if side == C.SIDE_LEFT else paddle_rect.position.x - C.BALL_RADIUS
	events.append({"type": "paddle_hit"})


func _award_point(side: int, events: Array[Dictionary]) -> void:
	if side == C.SIDE_LEFT:
		left_score += 1
		serving_side = C.SIDE_RIGHT
	else:
		right_score += 1
		serving_side = C.SIDE_LEFT

	if left_score >= score_limit or right_score >= score_limit:
		winner_side = side
		events.append({"type": "win", "side": side})
	else:
		events.append({"type": "score", "side": side})
		reset_for_serve()


func _clamp_paddle(value: float) -> float:
	var half_height: float = C.PADDLE_SIZE.y * 0.5
	return clampf(value, half_height, C.ARENA_SIZE.y - half_height)
