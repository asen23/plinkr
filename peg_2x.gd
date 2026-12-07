extends Peg

@export var ball_scene: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func on_hit(ball: RigidBody2D, contact_normal: Vector2) -> void:
	if ball is not Ball:
		return
	ball = ball as Ball
	if not ball.can_multiply:
		return
	var ball2 := ball_scene.instantiate() as Ball
	add_child(ball2)
	ball2.position = contact_normal
	ball2.linear_velocity = contact_normal * 100
	ball2.can_multiply = false
