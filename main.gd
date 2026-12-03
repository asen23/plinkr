extends Node2D

@onready var _hud: Control = $UI/HUD

func _ready() -> void:
	_hud.get_countdown().timeout.connect(_on_countdown_finished)
	_hud.start_countdown(30.0)

func _on_countdown_finished() -> void:
	print("Time's up — shop / next wave / game over goes here later")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
