extends CharacterBody2D

class_name Player

@onready var sprite: AnimatedSprite2D = $GhostSprite
@onready var stunned_effect: AnimatedSprite2D = $StunnedEffect

@onready var hit_sfx: AudioStreamPlayer = $HitSFX
@onready var delivered_sfx: AudioStreamPlayer = $DeliveredSFX

@export var DASH_SPEED: float = 400.0
@export_range(0.0, 1.0) var WALL_SLIDE_THRESHOLD: float = 0.4
@export var STUN_TIME: float = 5.0
@export var PUSHBACK_SPEED: float = 100.0
@export var PUSHBACK_TIME: float = 0.15
@export_range(0.0, 1.0) var IMPACT_THRESHOLD: float = 0.5


var is_dashing: bool = false
var dash_direction: Vector2 = Vector2.ZERO
var dash_distance_remaining: float = 0.0

var can_move: bool = true
var push_back_velocity: Vector2 = Vector2.ZERO
var push_back_time_remaining: float = 0.0

var float_tween: Tween

@export var camera: Camera2D

func _ready() -> void:
	start_floating()
	sprite.play("idle")
	stunned_effect.modulate.a = 0.0

func _unhandled_input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("dash") and can_move:
		var mouse: Vector2 = get_global_mouse_position()
		dash_direction = global_position.direction_to(mouse)
		dash_distance_remaining = global_position.distance_to(mouse)
		is_dashing = true
		if float_tween and float_tween.is_valid():
			float_tween.pause()
		sprite.play("dash")

func _physics_process(delta: float) -> void:
	if is_dashing:
		dash(delta)
	elif push_back_time_remaining > 0:
		pushback(delta)
	else:
		velocity = Vector2.ZERO
	
	if velocity.x != 0:
		sprite.flip_h = velocity.x < 0

func dash(delta: float) -> void:
	var step: float = min(DASH_SPEED * delta, dash_distance_remaining)
		
	velocity = DASH_SPEED * dash_direction
	move_and_slide()
	
	dash_distance_remaining -= step
	
	if get_slide_collision_count() > 0:
		for i in get_slide_collision_count():
			var collision:= get_slide_collision(i)
			var normal: Vector2 = collision.get_normal()
			var collider:= collision.get_collider()
			var impact: float = -dash_direction.dot(normal)
			
			if collision.get_collider().is_in_group("obstacles") and impact > IMPACT_THRESHOLD:
				GameManager.too_many_hits()
				camera.trigger_shake()
				flash()
				hit_obstacle(collider)
				return
		
			if impact > WALL_SLIDE_THRESHOLD:
				stop_dash()
				return
		
	if dash_distance_remaining <= 0.0:
		stop_dash()

func hit_obstacle(obstacle: Node) -> void:
	var hit_direction: Vector2 = dash_direction
	stop_dash()
	
	can_move = false
	push_back_velocity = -hit_direction * PUSHBACK_SPEED
	push_back_time_remaining = PUSHBACK_TIME
	
	sprite.play("stunned")
	hit_sfx.play()
	
	stunned_effect.modulate.a = 1.0
	stunned_effect.play("stunned")
	
	if obstacle.has_method("stun"):
		obstacle.stun()
	
	await get_tree().create_timer(STUN_TIME).timeout
	
	can_move = true
	
	stunned_effect.modulate.a = 0.0
	stunned_effect.stop()
	
	sprite.play("idle")

func pushback(delta: float) -> void:
	velocity = push_back_velocity
	move_and_slide()
	
	push_back_time_remaining -= delta
	if push_back_time_remaining <= 0.0:
		push_back_time_remaining = 0.0
		push_back_velocity = Vector2.ZERO
		velocity = Vector2.ZERO
	
	
func start_floating() -> void:
	if float_tween and float_tween.is_valid():
		float_tween.play()
		return
	
	float_tween = create_tween().set_loops()
	float_tween.set_trans(Tween.TRANS_SINE)
	float_tween.set_ease(Tween.EASE_IN_OUT)
	
	float_tween.tween_property(sprite, "position:y", -3.0, 1.0)
	float_tween.tween_property(sprite, "position:y", 0.0, 1.0)

func flash() -> void:
	sprite.modulate = Color.RED
	Engine.time_scale = 0.05
	await get_tree().create_timer(0.1, true, false, true).timeout
	Engine.time_scale = 1.0
	sprite.modulate = Color.WHITE

func stop_dash()->void:
	velocity = Vector2.ZERO
	is_dashing = false
	start_floating()
	sprite.play("idle")
	


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("delivery_targets") and body.is_needy:
		delivered_sfx.play()
		GameManager.delivery_completed()
		body.become_happy()
