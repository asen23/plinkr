@tool
extends PanelContainer
class_name ShopItem

signal purchased(item: ShopItem)

var data: ShopItemData

@onready var _name_label: Label = $VBoxContainer/NameLabel
@onready var _price_label: Label = $VBoxContainer/PriceLabel
@onready var _buy_btn: Button = $VBoxContainer/BuyButton
@onready var _icon: TextureRect = $VBoxContainer/Icon

func _ready() -> void:
	if Engine.is_editor_hint():
		return

	_buy_btn.pressed.connect(_on_buy_pressed)
	GameState.money_changed.connect(_update_affordability)

func setup(new_data: ShopItemData) -> void:
	data = new_data

	_name_label.text = data.item_name
	_price_label.text = "%d" % data.price
	_icon.texture = data.icon

	if Engine.is_editor_hint(): return

	_update_affordability(GameState.money)

func _on_buy_pressed() -> void:
	if GameState.try_spend(data.price):
		purchased.emit(self)

func _update_affordability(_money: int) -> void:
	_buy_btn.disabled = not GameState.can_afford(data.price)
