extends Resource
class_name ShopItemData

@export var item_name: String = "Item"
@export var price: int = 100
@export var icon: Texture2D
@export_multiline var description: String = ""

# Instead of metadata, define the effect directly with a typed enum.
enum EffectType { ADD_BALL, SPAWN_PEG, SPEED_BOOST }
@export var effect_type: EffectType = EffectType.ADD_BALL

# Use generic exported vars for all effects, or a Dictionary for extra params.
@export var effect_value: int = 1
