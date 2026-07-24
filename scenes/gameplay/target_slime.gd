extends CharacterBody2D

@onready var need: Sprite2D = $Need
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

var is_needy: bool = true

func _ready() -> void:
	sprite.play("needy")
		

func become_happy() -> void:
	need.modulate.a = 0.0
	sprite.modulate.a = 0.9
	sprite.play("happy")
	get_tree().create_timer(3.0).timeout.connect(
		func(): 
			need.modulate.a = 1.0
			sprite.play("needy")
	)
