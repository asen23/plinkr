class_name Ball
extends RigidBody2D

var can_multiply: bool = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	for i in state.get_contact_count():
		var collider := state.get_contact_collider_object(i)
		if collider is Peg:
			var normal := state.get_contact_local_normal(i)
			collider.on_hit(self, normal)

func _on_body_entered(body: Node) -> void:
	GameState.add_money(1)
