extends Control

@onready var _money_label: Label = %MoneyLabel

func _ready() -> void:
    GameState.money_changed.connect(_on_money_changed)
    _refresh()


func _on_money_changed(_new_money: int) -> void:
    _refresh()


func _refresh() -> void:
    _money_label.text = "%d" % GameState.money
