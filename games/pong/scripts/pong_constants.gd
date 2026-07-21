extends RefCounted

const ARENA_SIZE: Vector2 = Vector2(960.0, 540.0)
const PADDLE_SIZE: Vector2 = Vector2(16.0, 96.0)
const PADDLE_MARGIN: float = 46.0
const PADDLE_SPEED: float = 430.0
const BALL_RADIUS: float = 8.0
const BALL_BASE_SPEED: float = 330.0
const BALL_SPEED_STEP: float = 14.0
const BALL_MAX_SPEED: float = 560.0
const MAX_BOUNCE_ANGLE: float = 1.05

const SIDE_LEFT: int = -1
const SIDE_RIGHT: int = 1
const SCORE_LIMITS: Array[int] = [3, 5, 10]

const COLOR_BACKGROUND: Color = Color(0.0, 0.0, 0.0)
const COLOR_PRIMARY: Color = Color(0.92, 0.96, 1.0)
const COLOR_ACCENT: Color = Color(0.0, 0.86, 1.0)
const COLOR_DIM: Color = Color(0.25, 0.38, 0.42)

enum GameState { TITLE, SETTINGS, SERVE, PLAYING, PAUSED, WIN }


static func right_player_name(one_player_vs_ai: bool) -> String:
	return "AI" if one_player_vs_ai else "Right Player"


static func mode_text(one_player_vs_ai: bool) -> String:
	return "1P vs AI" if one_player_vs_ai else "Local 2P"
