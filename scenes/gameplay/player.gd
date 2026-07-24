extends CharacterBody2D

class_name Player

@onready var sprite: AnimatedSprite2D = $GhostSprite


@export var DASH_SPEED: float = 400.0
@export_range(0.0, 1.0) var WALL_SLIDE_THRESHOLD: float = 0.4

var is_dashing: bool = false
var dash_direction: Vector2 = Vector2.ZERO
var dash_distance_remaining: float = 0.0

var float_tween: Tween

func _ready() -> void:
	start_floating()
	sprite.play("idle")

func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("dash"):
		var mouse: Vector2 = get_global_mouse_position()
		dash_direction = global_position.direction_to(mouse)
		dash_distance_remaining = global_position.distance_to(mouse)
		is_dashing = true
		if float_tween and float_tween.is_valid():
			float_tween.pause()
		sprite.play("dash")

func _physics_process(delta: float) -> void:
	if is_dashing:
		var step: float = min(DASH_SPEED * delta, dash_distance_remaining)
		
		velocity = DASH_SPEED * dash_direction
		move_and_slide()
		
		dash_distance_remaining -= step
		
		if get_slide_collision_count() > 0:
			var collision:= get_slide_collision(0)
			var normal: Vector2 = collision.get_normal()
			
			var into_wall:float = -dash_direction.dot(normal)
			
			if into_wall > WALL_SLIDE_THRESHOLD:
				stop_dash()
		
		if dash_distance_remaining <= 0.0:
			stop_dash()
	
	if velocity.x != 0:
		sprite.flip_h = velocity.x < 0

func start_floating():
	if float_tween and float_tween.is_valid():
		float_tween.play()
		return
	
	float_tween = create_tween().set_loops()
	float_tween.set_trans(Tween.TRANS_SINE)
	float_tween.set_ease(Tween.EASE_IN_OUT)
	
	float_tween.tween_property(sprite, "position:y", -3.0, 1.0)
	float_tween.tween_property(sprite, "position:y", 0.0, 1.0)

func stop_dash():
	velocity = Vector2.ZERO
	is_dashing = false
	start_floating()
	sprite.play("idle")
	
