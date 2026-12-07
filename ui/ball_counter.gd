extends Control

@onready var _count_label: Label = %CountLabel

func _ready() -> void:
	Events.balls_changed.connect(_on_balls_changed)

func _on_balls_changed(remaining: int) -> void:
	_count_label.text = "%d" % remaining
