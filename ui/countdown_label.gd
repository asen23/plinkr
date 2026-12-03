extends Control

signal timeout

@onready var _label: Label = %TimeLabel
@onready var _timer: Timer = %CountdownTimer

var _pulse_tween: Tween
var _warning_threshold := 10.0
var _critical_threshold := 3.0


func _ready() -> void:
    _timer.timeout.connect(_on_timer_timeout)
    _start_pulse()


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

    if time_left <= _critical_threshold:
        _label.add_theme_color_override("font_color", Color("FF3B30"))
    elif time_left <= _warning_threshold:
        _label.add_theme_color_override("font_color", Color("FF9500"))
    else:
        _label.remove_theme_color_override("font_color")

    if time_left <= _critical_threshold and time_left > 0.0:
        _label.position = Vector2(randf_range(-2, 2), randf_range(-2, 2))
    else:
        _label.position = Vector2.ZERO


func _reset_juice() -> void:
    _label.position = Vector2.ZERO
    _label.remove_theme_color_override("font_color")


func _start_pulse() -> void:
    if _pulse_tween and _pulse_tween.is_valid():
        _pulse_tween.kill()

    _pulse_tween = create_tween().set_loops()
    _pulse_tween.tween_property(_label, "scale", Vector2(1.15, 1.15), 0.5)
    _pulse_tween.tween_property(_label, "scale", Vector2.ONE, 0.5)


func _on_timer_timeout() -> void:
    _label.text = "0"
    _label.add_theme_color_override("font_color", Color("FF3B30"))
    timeout.emit()
