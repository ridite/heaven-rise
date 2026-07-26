extends Node2D
@onready var boss: AnimatedSprite2D = $boss
@onready var ghost: Node2D = $ghost

func _ready() -> void:
	boss.play("default")

func _on_start_game_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/starting_cutscene.tscn")


func _on_timer_timeout() -> void:
	boss.play("angry")
	await get_tree().create_timer(0.5).timeout
	boss.play("default")
