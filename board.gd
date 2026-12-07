extends Node2D

@onready var spawner: Node = $Spawner

func _ready() -> void:
	Events.round_started.connect(_on_round_started)
	Events.round_ended.connect(_on_round_ended)

func _on_round_started(_round: int) -> void:
	spawner.start_round(GameState.max_ball)

func _on_round_ended(_round: int) -> void:
	spawner.end_round()
