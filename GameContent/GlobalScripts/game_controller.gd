extends Node

signal score_changed(score: int, required_score: int)

signal game_over()
signal game_start()

signal vignette_effect(color: Color)

signal cam_shake(intensity: int, time: float)

var game_time_scale : float = 1.0:
	set(value):
		game_time_scale = value
		var electrify: ShaderMaterial = load("res://GameContent/Shaders/ShaderMat/electrify.tres")
		
		electrify.set_shader_parameter("game_time_scale", value)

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

func set_game_paused(paused: bool):
	get_tree().paused = paused
	
func transition_time_scale(target_scale: float, duration: float) -> void:
	vignette_effect.emit(Color.BLACK)
	# Set process mode to always or idle if you still want transitions during slow-mo/pause
	var tween := create_tween()
	tween.set_process_mode(Tween.TWEEN_PROCESS_IDLE)
	tween.tween_property(self, "game_time_scale", target_scale, duration)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_OUT)
		
	while tween.is_running():
		await get_tree().create_timer(0.01).timeout
		#tween.set_speed_scale(game_time_scale)

	await get_tree().create_timer(duration, true, true, true).timeout
	tween.stop()
	tween.kill()
	#get_tree().paused = !target_scale
	
	while tween.is_running():
		print(game_time_scale)

func reset():
	spawn_delay = GlobalConfig.default_spawn_delay
	GameController.game_time_scale = 1.0
	print(GameController.game_time_scale)
	get_tree().paused = false
	SceneManager.load_scene("res://GameContent/Scenes/game.tscn")
	current_score = 0
