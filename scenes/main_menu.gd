extends Control
@onready var options: Panel = $Options
@onready var button_manager: VBoxContainer = $ButtonManager

func _ready() -> void:
	button_manager.visible = true
	options.visible = false
	
func _on_start_game_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/game.tscn")


func _on_options_pressed() -> void:
	button_manager.visible = false
	options.visible = true


func _on_exit_pressed() -> void:
	get_tree().quit()


func _on_close_pressed() -> void:
	button_manager.visible = true
	options.visible = false
