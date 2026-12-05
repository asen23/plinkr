extends Node2D

@onready var _hud = $UI/HUD

func _ready() -> void:
	_hud.get_countdown().timeout.connect(_on_round_over)
	_hud.start_countdown(10.0)

func _on_round_over() -> void:
	get_tree().paused = true
	await get_tree().create_timer(1.0).timeout

	get_tree().paused = false
	_hud.start_countdown(5.0)
