extends Node2D
@onready var time_label: Label = $Node2D/VBoxContainer/TimeLabel
@onready var delivered_label: Label = $Node2D/VBoxContainer/DeliveredLabel
@onready var gpu_particles_2d: GPUParticles2D = $GPUParticles2D
@onready var node_2d: Node2D = $Node2D

func _ready() -> void:
	node_2d.visible = false
	var time_ms: float = GameManager.get_elapsed_ms()
	var delivered: int = GameManager.delivered
	time_label.text = "Time taken: " + format_time(time_ms)
	delivered_label.text = "Deliveries done: "+ str(delivered)

func format_time(ms: int) -> String:
	var milliseconds: int = ms % 1000
	var seconds: int = (ms / 1000) % 60
	var minutes: int = ms / 60000

	return "%02d:%02d.%03d" % [minutes, seconds, milliseconds]


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")

func _on_ghost_intro_finished() -> void:
	gpu_particles_2d.emitting = true
	await gpu_particles_2d.finished
	gpu_particles_2d.visible = false
	node_2d.visible=true
