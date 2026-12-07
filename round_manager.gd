extends Node

@export var round_duration: float = 10.0

@onready var round_timer: Timer = $RoundTimer

var current_round: int = 0


func _ready() -> void:
	round_timer.one_shot = true
	round_timer.timeout.connect(end_current_round)

func begin() -> void:
	start_next_round()


func _process(_delta: float) -> void:
	if not round_timer.is_stopped():
		Events.round_time_updated.emit(round_timer.time_left)


func start_next_round() -> void:
	current_round += 1
	round_timer.start(round_duration)
	Events.round_started.emit(current_round)


func end_current_round() -> void:
	round_timer.stop()
	Events.round_time_updated.emit(0.0)
	Events.round_ended.emit(current_round)

	# TODO: wait until player ready
	await get_tree().create_timer(2).timeout
	if not is_inside_tree():
		return
	start_next_round()
