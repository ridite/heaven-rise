extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	animated_sprite_2d.play("normal")

func stun() -> void:
	flash()
	animated_sprite_2d.play("stunned")
	get_tree().create_timer(1).timeout.connect(func(): animated_sprite_2d.play("normal"))

func flash() -> void:
	animated_sprite_2d.modulate = Color.RED
	await get_tree().create_timer(0.1).timeout
	animated_sprite_2d.modulate = Color.WHITE
