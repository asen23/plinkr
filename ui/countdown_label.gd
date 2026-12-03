extends Control

signal timeout

@onready var _label: Label = %TimeLabel
@onready var _timer: Timer = %CountdownTimer

var _pulse_tween: Tween

@export_group("Timing")
## The time (in seconds) when the label turns orange.
@export var warning_threshold: float = 10.0
## The time (in seconds) when the label turns red and shakes.
@export var critical_threshold: float = 3.0

@export_group("Colors")
## Color when time is > warning_threshold
@export var normal_color: Color = Color.WHITE
## Color when time is <= warning_threshold
@export var warning_color: Color = Color("FF9500") # Orange
## Color when time is <= critical_threshold
@export var critical_color: Color = Color("FF3B30") # Red

@export_group("Animation")
## How big the label gets during the pulse (1.0 = normal size).
@export var pulse_scale: float = 1.15
## How long one full pulse takes (in seconds).
@export var pulse_speed: float = 0.5
## How much the label shakes when panicking.
@export var shake_intensity: float = 0.05


func _ready() -> void:
    _timer.timeout.connect(_on_timer_timeout)
    _update_root_pivot.call_deferred()
    resized.connect(_update_root_pivot)
    _start_pulse()


func _update_root_pivot() -> void:
    pivot_offset = size / 2.0


func start_countdown(duration: float) -> void:
    _timer.wait_time = duration
    _timer.start()
    _refresh_label()


func stop_countdown() -> void:
    _timer.stop()
    _reset_juice()


func _process(_delta: float) -> void:
    if _timer.is_stopped():
        return
    _refresh_label()
    _update_juice()


func _refresh_label() -> void:
    _label.text = "%d" % ceili(_timer.time_left)


func _update_juice() -> void:
    var time_left := _timer.time_left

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
    _label.modulate = normal_color


func _start_pulse() -> void:
    if _pulse_tween and _pulse_tween.is_valid():
        _pulse_tween.kill()

    _pulse_tween = create_tween().set_loops()
    _pulse_tween.tween_property(self, "scale", Vector2(pulse_scale, pulse_scale), pulse_speed)
    _pulse_tween.tween_property(self, "scale", Vector2.ONE, pulse_speed)


func _on_timer_timeout() -> void:
    _label.text = "0"
    _label.modulate = critical_color
    timeout.emit()
