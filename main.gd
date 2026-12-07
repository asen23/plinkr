extends Node

@onready var round_manager: Node = $RoundManager

func _ready() -> void:
	round_manager.begin()
