extends Node2D

@export var ball_count: int = 10
@export var ball_scene: PackedScene
@export var spread_degrees: float = 1.0
@export var drop_speed: float = 100.0
@export var cooldown_ms: int = 250
var is_pressing: bool = false
var cur_mouse_pos: Vector2 = Vector2(0, 0)
var last_call_time: int = 0

var balls_remaining: int = 0
var _max_balls: int = 0
var _enabled: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if is_pressing:
		spawn_ball()

func spawn_ball() -> void:
	if balls_remaining <= 0:
		return
	var cur_time = Time.get_ticks_msec()
	if cur_time - last_call_time < cooldown_ms:
		return
	last_call_time = cur_time
	balls_remaining -= 1
	Events.balls_changed.emit(balls_remaining)
	var ball := ball_scene.instantiate() as RigidBody2D
	ball.position = cur_mouse_pos
	var half_spread: float = deg_to_rad(spread_degrees / 2.0)
	var random_angle: float = randf_range(-half_spread, half_spread)
	var drop_direction: Vector2 = Vector2.DOWN.rotated(random_angle)
	ball.linear_velocity = drop_direction * drop_speed
	add_child(ball)


func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed() != is_pressing:
			is_pressing = event.is_pressed()
	if event is InputEventMouseMotion:
		cur_mouse_pos = event.position


func _on_mouse_exited() -> void:
	is_pressing = false


func _on_mouse_entered() -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		is_pressing = true


func start_round(max_balls: int) -> void:
	_max_balls = max_balls
	balls_remaining = max_balls
	_enabled = true
	Events.balls_changed.emit(balls_remaining)

func end_round() -> void:
	_enabled = false
	is_pressing = false
