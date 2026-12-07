extends Control

@onready var _money_label: Label = %MoneyLabel

func _ready() -> void:
	GameState.money_changed.connect(_on_money_changed)
	_refresh_money_text()

func _on_money_changed(_new_money: int) -> void:
	_refresh_money_text()

func _refresh_money_text() -> void:
	_money_label.text = "%d" % GameState.money
