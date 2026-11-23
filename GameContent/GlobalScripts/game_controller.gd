extends Node

signal score_changed(score: int, required_score: int)

signal game_over()
signal game_start()

signal vignette_effect(color: Color)

signal cam_shake(intensity: int, time: float)

var current_score: int:
	set(value):
		if value >= 0:
			current_score = value
			score_changed.emit(value, required_score)
			if value >= required_score:
				game_over.emit()
		
var required_score: int

var spawn_delay: float = 1.0

var inf_dash : bool = false

func _ready() -> void:
	game_over.connect(transition_time_scale.bind([0.0, 0.1]))

func set_game_paused(paused: bool):
	get_tree().paused = paused
	Engine.time_scale = 1.0
	
func transition_time_scale(target_scale: float, duration: float) -> void:
	vignette_effect.emit(Color.BLACK)
	var tween := create_tween()
	# Set process mode to always or idle if you still want transitions during slow-mo/pause
	tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	tween.tween_property(Engine, "time_scale", target_scale, duration)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_OUT)

	await get_tree().create_timer(0.5, true, true, true).timeout
	tween.stop()
	get_tree().paused = !target_scale

func reset():
	spawn_delay = GlobalConfig.default_spawn_delay
	Engine.time_scale = 1.0
	get_tree().paused = false
	SceneManager.load_scene("res://GameContent/Scenes/game.tscn")
	current_score = 0
