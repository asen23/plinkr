@tool
extends Button
class_name SkillNode

signal attempted_purchase(node: SkillNode)

enum SkillState { LOCKED, AVAILABLE, PURCHASED }

@export var skill_id: String = "empty"
@export var skill_name: String = "empty +1"
@export var description: String = "Replace this description."
@export var cost: int = 100
@export var prerequisites: Array[SkillNode] = []

var state: SkillState = SkillState.LOCKED:
    set(value):
        state = value
        _update_visuals()

func _ready() -> void:
    _update_visuals()
    if Engine.is_editor_hint():
        return
    pressed.connect(_on_pressed)
    mouse_entered.connect(_on_hover.bind(true))
    mouse_exited.connect(_on_hover.bind(false))

func _on_pressed() -> void:
    match state:
        SkillState.AVAILABLE: attempted_purchase.emit(self)
        SkillState.LOCKED:    print("locked")

func _on_hover(is_hovering: bool) -> void:
    var target := Vector2(1.1, 1.1) if is_hovering and state != SkillState.LOCKED else Vector2.ONE
    create_tween().tween_property(self, "scale", target, 0.1)

func _update_visuals() -> void:
    match state:
        SkillState.LOCKED:
            modulate = Color(0.3, 0.3, 0.3)
            text = str(cost)
            disabled = false
        SkillState.AVAILABLE:
            modulate = Color.WHITE
            text = str(cost)
            disabled = false
        SkillState.PURCHASED:
            modulate = Color(0.5, 1.0, 0.5)
            text = "OWNED"
            disabled = true
