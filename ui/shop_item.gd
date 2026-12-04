extends PanelContainer
class_name ShopItem

signal purchased(item: ShopItem)

@export var item_name: String = "Item"
@export var price: int = 100

@onready var _name_label: Label = $VBoxContainer/NameLabel
@onready var _price_label: Label = $VBoxContainer/PriceLabel
@onready var _buy_btn: Button = $VBoxContainer/BuyButton

func _ready() -> void:
	_name_label.text = item_name
	_price_label.text = "%d" % price
	_buy_btn.pressed.connect(_on_buy_pressed)
	GameState.money_changed.connect(_update_affordability)
	_update_affordability(GameState.money)

func _on_buy_pressed() -> void:
	if GameState.try_spend(price):
		purchased.emit(self)
		queue_free()

func _update_affordability(_money: int) -> void:
	_buy_btn.disabled = not GameState.can_afford(price)
