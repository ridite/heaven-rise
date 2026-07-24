extends Node
class_name GameManager

signal change_count(new_count: int)
signal job_made(count: int)

var starting_count: int = 50
var passive_increase: int = 1
var angry_increase: int = 5
var delivery_decrease: int = 1

var count: int = 0
func _ready() -> void:
	count = starting_count

func delivery_completed() -> void:
	count -= delivery_decrease
	change_count.emit(count)

func too_many_hits() -> void:
	count += angry_increase
	job_made.emit(angry_increase)

func _on_timer_timeout() -> void:
	count += passive_increase
	change_count.emit(count)
	job_made.emit(passive_increase)
