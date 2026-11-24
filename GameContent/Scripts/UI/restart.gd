extends Panel

func _ready() -> void:
	GameController.game_over.connect(display)

func display():
	$Button.visible = true
	GameController.transition_time_scale(0.0, 0.5)

func _on_pressed() -> void:
	GameController.reset()
