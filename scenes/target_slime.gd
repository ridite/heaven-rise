extends CharacterBody2D

@onready var need: Sprite2D = $Need
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var delivered_effect: Node2D = $DeliveredEffect

var is_needy: bool = true

func _ready() -> void:
	sprite.play("needy")
		

func become_happy() -> void:
	if not is_needy:
		return
	is_needy = false
	need.modulate.a = 0.0
	sprite.modulate.a = 0.5
	sprite.play("happy")
	delivered_effect.play()
	get_tree().create_timer(15.0).timeout.connect(
		func()->void: 
			need.modulate.a = 1.0
			sprite.modulate.a = 1.0
			sprite.play("needy")
			is_needy = true
	)
