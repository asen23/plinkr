extends Control
signal closed

@export var items_to_sell: Array[PackedScene] = []
@onready var _container: Container = $Panel/ItemContainer
@onready var _close_button: Button = $Panel/CloseButton

func _ready() -> void:
	_close_button.pressed.connect(_on_closed)
	_generate_shop()

func _generate_shop() -> void:
	for child in _container.get_children():
		child.queue_free()

	for scene in items_to_sell:
		if scene:
			var item_ui = scene.instantiate()

			if item_ui is ShopItem:
				_container.add_child(item_ui)
				item_ui.purchased.connect(_on_item_purchased)
			else:
				push_error("Tried to put a non-ShopItem scene in the shop: " + scene.resource_path)
				item_ui.queue_free()

func _on_item_purchased(item: ShopItem) -> void:
	print("Player bought: ", item.item_name)

func _on_closed() -> void :
	closed.emit()
