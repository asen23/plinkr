@tool
extends Control
signal closed

@export var shop_item_scene: PackedScene = preload("res://ui/shop_item/shop_item.tscn")
@export var items_to_sell: Array[ShopItemData] = []:
	set(value):
		items_to_sell = value
		if Engine.is_editor_hint() and is_node_ready():
			_generate_shop()

@onready var _container: Container = $Panel/ItemContainer
@onready var _close_button: Button = $Panel/CloseButton

func _ready() -> void:
	if Engine.is_editor_hint():
		_generate_shop()
		return

	_close_button.pressed.connect(_on_closed)
	_generate_shop()

func _generate_shop() -> void:
	for child in _container.get_children():
		child.queue_free()

	for data in items_to_sell:
		if data:
			var item_ui = shop_item_scene.instantiate(PackedScene.GEN_EDIT_STATE_INSTANCE)

			if item_ui is ShopItem:
				_container.add_child(item_ui)
				item_ui.owner = get_tree().edited_scene_root
				item_ui.setup(data)

				if not Engine.is_editor_hint():
					item_ui.purchased.connect(_on_item_purchased)
			else:
				push_error("The shop_item_scene is not a ShopItem!")
				item_ui.queue_free()

func _on_item_purchased(item: ShopItem) -> void:
	var data = item.data
	print("Player bought: ", data.item_name)

	match data.effect_type:
		ShopItemData.EffectType.ADD_BALL:
			print("Adding ", data.effect_value, " balls!")
		ShopItemData.EffectType.SPAWN_PEG:
			print("Spawning a peg!")

func _on_closed() -> void:
	closed.emit()
