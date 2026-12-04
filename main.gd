extends Node2D

@onready var _hud = $UI/HUD
@onready var _shop = $UI/Shop
# @onready var _skill_tree = $UILayer/SkillTree

func _ready() -> void:
	_shop.hide()

	_hud.get_countdown().timeout.connect(_on_round_over)
	_hud.start_countdown(15.0) # Start first round

func _on_round_over() -> void:
	get_tree().paused = true
	await get_tree().create_timer(1.0).timeout # Let the ball settle

	await _open_menu(_shop)

	# Both menus are closed. Resume game.
	get_tree().paused = false
	_hud.start_countdown(15.0)

func _open_menu(menu: Control) -> void:
	menu.show()
	await menu.closed # The script waits right here until the menu emits 'closed'
	menu.hide()
