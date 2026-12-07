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

func can_afford(amount: int) -> bool:
	return _money >= amount

func try_spend(amount: int) -> bool:
	if (amount < 0 || amount > money): return false
	_set_money(money - amount)
	return true

var max_ball: int:
	get:
		return _max_ball
var _max_ball: int = 20

func add_max_ball(n: int) -> void:
	if n == 0: return
	_max_ball = maxi(_max_ball + n, 0)
