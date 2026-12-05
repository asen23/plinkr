@tool
extends Control

signal closed
signal skill_purchased(skill_id: String)

@onready var _nodes_container: Control = $Nodes
@onready var _lines: Node2D = $Lines
@onready var _close_btn: Button = $CloseButton

func _ready() -> void:
    if Engine.is_editor_hint():
        set_process(true)
        return
    _close_btn.pressed.connect(func(): closed.emit())
    GameState.money_changed.connect(_refresh_tree)
    _refresh_tree(GameState.money)

func _process(_delta: float) -> void:
    if Engine.is_editor_hint():
        _draw_lines()

func _refresh_tree(_money: int) -> void:
    for node in _get_all_nodes():
        if node.state == SkillNode.SkillState.PURCHASED:
            continue
        node.state = SkillNode.SkillState.AVAILABLE if _can_unlock(node) else SkillNode.SkillState.LOCKED
    _draw_lines()

func _can_unlock(node: SkillNode) -> bool:
    for prereq in node.prerequisites:
        if prereq.state != SkillNode.SkillState.PURCHASED:
            return false
    return true

func _get_all_nodes() -> Array[SkillNode]:
    var nodes: Array[SkillNode] = []
    for child in _nodes_container.get_children():
        if child is SkillNode:
            nodes.append(child)
            if not child.attempted_purchase.is_connected(_on_node_attempted_purchase):
                child.attempted_purchase.connect(_on_node_attempted_purchase)
    return nodes

func _draw_lines() -> void:
    for child in _lines.get_children():
        child.queue_free()

    for node in _get_all_nodes():
        for prereq in node.prerequisites:
            if not is_instance_valid(prereq):
                continue
            var line := Line2D.new()
            line.add_point(node.position + node.size / 2.0)
            line.add_point(prereq.position + prereq.size / 2.0)
            line.width = 4.0
            line.default_color = _get_line_color(node, prereq)
            _lines.add_child(line)

func _get_line_color(node: SkillNode, prereq: SkillNode) -> Color:
    if node.state == SkillNode.SkillState.PURCHASED: return Color(0.5, 1.0, 0.5) # green
    if prereq.state == SkillNode.SkillState.PURCHASED: return Color(1.0, 1.0, 0.5) # yellow
    return Color(0.5, 0.5, 0.5) # grey

func _on_node_attempted_purchase(node: SkillNode) -> void:
    if GameState.try_spend(node.cost):
        print("purchased %s" % node.name)
        node.state = SkillNode.SkillState.PURCHASED
        skill_purchased.emit(node.skill_id)
        _refresh_tree(GameState.money)
