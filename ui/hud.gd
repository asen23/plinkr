extends Control

@onready var _money_label: Label = %MoneyLabel
@onready var _countdown: Control = %CountdownLabel

func _ready() -> void:
	GameState.money_changed.connect(_on_money_changed)
	_refresh_money_text()


func _on_money_changed(_new_money: int) -> void:
	_refresh_money_text()

func _refresh_money_text() -> void:
	_money_label.text = "%d" % GameState.money



func start_countdown(duration: float) -> void:
	_countdown.start_countdown(duration)

func stop_countdown() -> void:
	_countdown.stop_countdown()

func get_countdown() -> Control:
	return _countdown
