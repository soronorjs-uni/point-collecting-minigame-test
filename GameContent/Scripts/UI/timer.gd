extends Label

@onready var timer: Timer = $Timer

var running = true

func _ready() -> void:
	timer.timeout.connect(_on_timer_timeout)

func _process(delta: float) -> void:
	if running:
		if timer.wait_time * GameController.game_time_scale > 0:
			timer.wait_time = timer.wait_time * GameController.game_time_scale
		var time: float = timer.time_left * GameController.game_time_scale
		var seconds: int = int(time)
		var msec: int = int((time - seconds) * 1000)

		$".".text = "%02d:%03d" % [seconds, msec]
		
		GameController.spawn_delay -= 0.05 * delta

func _on_timer_timeout() -> void:
	await get_tree().create_timer(0.2).timeout
	GameController.game_over.emit()
	running = false
	$".".text = "Time Out!"
