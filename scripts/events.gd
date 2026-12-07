extends Node

@warning_ignore_start("UNUSED_SIGNAL")
signal round_started(round: int)
signal round_ended(round: int)
signal round_time_updated(time_left: float)

signal balls_changed(remaining: int)
@warning_ignore_restore("UNUSED_SIGNAL")
