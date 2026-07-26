extends Node

signal change_count(new_count: int)
signal job_made(count: int)

var starting_count: int = 50
var passive_increase: int = 1
var angry_increase: int = 3
var delivery_decrease: int = 1

var LIMIT: int = 80

var count: int = 0
var start_time: int
var pause_start_time: int = 0
var paused_time: int = 0
var paused: float = 0.0
var delivered: int = 0

func start_game() -> void:
	start_time = Time.get_ticks_msec()
	count = starting_count
	change_count.emit(count)
	
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("debug_fail"):
		failed()
		return
	if Input.is_action_just_pressed("debug_win"):
		won()
		return
		
	if count <= 0:
		won()
		return
	
	if count > LIMIT:
		failed()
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
	get_tree().change_scene_to_file("res://scenes/won.tscn")

func failed()-> void:
	get_tree().change_scene_to_file("res://scenes/fail.tscn")
	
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
