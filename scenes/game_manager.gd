extends Node
@onready var timer: Timer = $Timer

signal change_count(new_count: int)
signal job_made(count: int)
signal game_failed
signal game_won

var starting_count: int = 50
var passive_increase: int = 1
var angry_increase: int = 3
var delivery_decrease: int = 1

var LIMIT: int = 70

var count: int = 50
var start_time: int
var pause_start_time: int = 0
var paused_time: int = 0
var paused: float = 0.0
var delivered: int = 0

func start_game() -> void:
	start_time = Time.get_ticks_msec()
	reset()
	change_count.emit(count)
	timer.start()

func reset():
	count = starting_count
	paused_time = 0
	pause_start_time = 0
	delivered = 0
	
func _process(_delta: float) -> void:
		
	if count <= 0:
		won()
		timer.stop()
		return
	
	if count > LIMIT:
		failed()
		timer.stop()
		return

func pause():
	if get_tree().paused:
		return

	pause_start_time = Time.get_ticks_msec()
	get_tree().paused = true

func resume():
	if !get_tree().paused:
		return

	paused_time += Time.get_ticks_msec() - pause_start_time
	get_tree().paused = false

func get_elapsed_ms() -> int:
	return Time.get_ticks_msec() - start_time - paused_time
	
func won()-> void:
	game_won.emit()
	reset()

func failed()-> void:
	game_failed.emit()
	reset()
	
func delivery_completed() -> void:
	delivered += delivery_decrease
	count -= delivery_decrease
	change_count.emit(count)


func too_many_hits() -> void:
	count += angry_increase
	change_count.emit(count)      # <-- Missing
	job_made.emit(angry_increase)


func _on_timer_timeout() -> void:
	count += passive_increase
	change_count.emit(count)
	job_made.emit(passive_increase)
