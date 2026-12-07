extends Control
@onready var _label: Label = %TimeLabel

var _pulse_tween: Tween
var _exit_tween: Tween

@export_group("Timing")
## The time (in seconds) when the label turns orange.
@export var warning_threshold: float = 5.0
## The time (in seconds) when the label turns red and shakes.
@export var critical_threshold: float = 3.0

@export_group("Colors")
@export var normal_color: Color = Color.WHITE
@export var warning_color: Color = Color("FF9500")
@export var critical_color: Color = Color("FF3B30")

@export_group("Animation")
@export var pulse_scale: float = 1.15
@export var pulse_speed: float = 0.5
@export var shake_intensity: float = 0.05
@export var exit_scale: float = 1.4
@export var exit_duration: float = 0.5


func _ready() -> void:
	_update_root_pivot.call_deferred()
	resized.connect(_update_root_pivot)

	Events.round_time_updated.connect(_on_time_updated)
	Events.round_started.connect(_on_round_started)
	Events.round_ended.connect(_on_round_ended)


func _update_root_pivot() -> void:
	pivot_offset = size / 2.0


func _on_time_updated(time_left: float) -> void:
	_label.text = "%d" % ceili(time_left)
	_update_juice(time_left)


func _update_juice(time_left: float) -> void:
	if time_left <= critical_threshold:
		_label.modulate = critical_color
		_label.rotation = randf_range(-shake_intensity, shake_intensity)
	elif time_left <= warning_threshold:
		_label.modulate = warning_color
		_label.rotation = 0.0
	else:
		_label.modulate = normal_color
		_label.rotation = 0.0

func _reset_juice() -> void:
	_label.rotation = 0.0
	_label.modulate = normal_color   # includes alpha = 1.0

func _start_pulse() -> void:
	_stop_pulse()
	_pulse_tween = create_tween().set_loops()
	_pulse_tween.tween_property(self, "scale", Vector2(pulse_scale, pulse_scale), pulse_speed)
	_pulse_tween.tween_property(self, "scale", Vector2.ONE, pulse_speed)

func _stop_pulse() -> void:
	if _pulse_tween and _pulse_tween.is_valid():
		_pulse_tween.kill()
	scale = Vector2.ONE

func _play_exit() -> void:
	if _exit_tween and _exit_tween.is_valid():
		_exit_tween.kill()

	_label.modulate = critical_color
	_exit_tween = create_tween().set_parallel()
	_exit_tween.tween_property(self, "scale", Vector2(exit_scale, exit_scale), exit_duration * 0.6) \
		.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BACK)
	_exit_tween.tween_property(_label, "modulate:a", 0.0, exit_duration) \
		.set_ease(Tween.EASE_IN)
	_exit_tween.chain().tween_callback(hide)

func _on_round_started(_round: int) -> void:
	if _exit_tween and _exit_tween.is_valid():
		_exit_tween.kill()
	_reset_juice()
	show()
	_start_pulse()

func _on_round_ended(_round: int) -> void:
	_stop_pulse()
	_play_exit()
