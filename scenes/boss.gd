extends Node2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	animated_sprite_2d.play("idle")


func _on_game_manager_job_made(count: int) -> void:
	if count==1:
		animated_sprite_2d.play("normal_job")
		await get_tree().create_timer(0.5).timeout
		animated_sprite_2d.play("idle")
	if count>1:
		animated_sprite_2d.play("angry_job")
		await get_tree().create_timer(0.5).timeout
		animated_sprite_2d.play("idle")
