extends Node2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var walking: bool = true
var walk_time: float = 0
var move_tween: Tween
var wobble_tween : Tween
signal screamed
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animated_sprite_2d.play("default")
	walk()

func _process(delta):
	if walking:
		walk_time += delta
		animated_sprite_2d.rotation_degrees = sin(walk_time * 10.0) * 6.0
	else:
		animated_sprite_2d.rotation_degrees = 0.0
		
func walk():
	move_tween = create_tween()
	move_tween.set_trans(Tween.TRANS_SINE)
	move_tween.set_ease(Tween.EASE_IN_OUT)
	move_tween.tween_property(self, "position:x", 490, 3)

	await move_tween.finished

	walking = false
	animated_sprite_2d.rotation_degrees = 0

	animated_sprite_2d.play("angry")
	await get_tree().create_timer(0.5).timeout
	animated_sprite_2d.play("default")
	screamed.emit()

	
