extends Node

signal money_changed(new_cash: int)

var money: int:
    get:
        return _money

var _money: int = 0

func reset() -> void:
    _set_money(0)

func add_money(amount: int) -> void:
    if amount == 0: return
    _set_money(maxi(_money + amount, 0))

func _set_money(n: int) -> void:
    if n == _money: return
    _money = n
    money_changed.emit(_money)
