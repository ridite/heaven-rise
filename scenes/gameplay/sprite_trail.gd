extends Node

@onready var player: Player = $".."
@onready var sprite_2d: AnimatedSprite2D = $"../Sprite2D"

@export_group("Settings")
@export_range(1, 10, 1) var frame_count_trigger: int = 1
@export_range(1, 15, 1) var spacing: float = 3

var last_spawn_pos: Vector2 = Vector2.ZERO

var spriteArray: Array[AnimatedSprite2D]

func setup_sprite_array():
	for i in 40:
		var new_sprite: AnimatedSprite2D = sprite_2d.duplicate()
		new_sprite.z_index = 0
		new_sprite.modulate.a = 0
		get_tree().root.add_child.call_deferred(new_sprite)
		spriteArray.append(new_sprite)

func  _ready() -> void:
	setup_sprite_array()

func _process(delta: float) -> void:
	if not player.is_dashing:
		last_spawn_pos = player.global_position
		return
		
	var player_pos: Vector2 = player.global_position
	var dist_covered: float = player_pos.distance_to(last_spawn_pos)
	if dist_covered < spacing:
		return
		
	var ghost_sprite_count: int = int(dist_covered) / spacing
		
	for i in range(ghost_sprite_count):
		if spriteArray.is_empty():
			break
		var sprite: AnimatedSprite2D = spriteArray.pop_front() as AnimatedSprite2D
		var spawn_pos: Vector2 = last_spawn_pos + last_spawn_pos.direction_to(player_pos)*spacing*(i+1)
		spawn_ghost(sprite, spawn_pos)
		
		recycle_sprite(sprite)

	last_spawn_pos = player_pos
	
func spawn_ghost(sprite: AnimatedSprite2D, pos: Vector2) -> void:
	sprite.flip_h = sprite_2d.flip_h
	sprite.global_position = pos
	sprite.start_fading()

func recycle_sprite(sprite: AnimatedSprite2D):
	get_tree().create_timer(0.4).timeout.connect(
		func(): spriteArray.append(sprite)
	)
