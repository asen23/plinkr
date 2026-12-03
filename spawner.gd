extends Node2D

@export var ball_count: int = 10
@export var ball_scene: PackedScene
@export var spread_degrees: float = 45.0
@export var drop_speed: float = 100.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(ball_count):
		spawn_ball()
		await get_tree().create_timer(0.5).timeout


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func spawn_ball() -> void:
	var ball := ball_scene.instantiate()
	var half_spread: float = deg_to_rad(spread_degrees / 2.0)
	var random_angle: float = randf_range(-half_spread, half_spread)
	var drop_direction: Vector2 = Vector2.DOWN.rotated(random_angle)
	ball.linear_velocity = drop_direction * drop_speed
	add_child(ball)
