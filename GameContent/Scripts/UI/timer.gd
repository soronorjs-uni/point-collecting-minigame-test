extends Label

@onready var timer: Timer = $Timer

var running = true

func _ready() -> void:
	timer.timeout.connect(_on_timer_timeout)

func _process(delta: float) -> void:
	if running:
		var time: float = timer.time_left
		var seconds: int = int(time)
		var msec: int = int((time - seconds) * 1000)

		$".".text = "%02d:%03d" % [seconds, msec]
		
		GameController.spawn_delay -= 0.05 * delta
		print(GameController.spawn_delay)

func _on_timer_timeout() -> void:
	GameController.game_over.emit()
	running = false
	$".".text = "Time Out!"
