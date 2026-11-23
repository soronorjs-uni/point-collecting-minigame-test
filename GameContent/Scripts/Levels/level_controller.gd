extends Node2D

@export var level_required_score: int = 10
@export var level_time: int = 10

@onready var timer: Timer = %Player.get_node("HUD/MarginContainer/Time/Timer")



func _ready():
	GameController.game_over.connect(game_over)
	GameController.game_start.connect(start_timer)
	GameController.required_score = level_required_score
	GameController.spawn_delay = 1.0
	SceneManager.set_scene_path(self.get_parent())
	SceneManager.current_scene = $"."
	GameController.score_changed.emit(GameController.current_score, GameController.required_score)
	GameController.set_game_paused(true)
	$PostProcessing.environment.adjustment_contrast = 1.0

func start_timer():
	timer.start(level_time)

func game_over():
	var environment: Environment = $PostProcessing.environment
	
	var tween = create_tween()
	tween.set_ignore_time_scale(true)
	tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	tween.tween_property(environment, "adjustment_contrast", 1.5, 0.5).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	tween.play()
