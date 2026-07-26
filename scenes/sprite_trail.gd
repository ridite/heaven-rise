extends Node

@onready var player: Player = $".."
@onready var ghost_sprite: AnimatedSprite2D = $"../GhostSprite"

@export_group("Settings")
@export_range(1, 15, 1) var spacing: float = 3
@export var texture: Texture2D

var last_spawn_pos: Vector2 = Vector2.ZERO

var spriteArray: Array[Sprite2D]

func setup_sprite_array()->void:
	for i in 40:
		var new_sprite: Sprite2D = Sprite2D.new()
		new_sprite.z_index = 0
		new_sprite.modulate.a = 0
		get_tree().root.add_child.call_deferred(new_sprite)
		spriteArray.append(new_sprite)

func  _ready() -> void:
	setup_sprite_array()

func _process(_delta: float) -> void:
	if not player.is_dashing:
		last_spawn_pos = player.global_position
		return
		
	var player_pos: Vector2 = player.global_position
	var dist_covered: float = player_pos.distance_to(last_spawn_pos)
	if dist_covered < spacing:
		return
		
	var ghost_sprite_count: int = int(dist_covered / spacing)
		
	for i in range(ghost_sprite_count):
		if spriteArray.is_empty():
			break
		var sprite: Sprite2D = spriteArray.pop_front() as Sprite2D
		var spawn_pos: Vector2 = last_spawn_pos + last_spawn_pos.direction_to(player_pos)*spacing*(i+1)
		spawn_ghost(sprite, spawn_pos)
		
		recycle_sprite(sprite)

	last_spawn_pos = player_pos
	
func spawn_ghost(sprite: Sprite2D, pos: Vector2) -> void:
	sprite.texture = texture
	sprite.flip_h = ghost_sprite.flip_h
	sprite.global_position = pos
	sprite.modulate.a = 0.8
	var fade_tween: Tween = create_tween()
	fade_tween.tween_property(sprite, "modulate:a", 0.0, 0.25)

func recycle_sprite(sprite: Sprite2D)->void:
	get_tree().create_timer(0.4).timeout.connect(
		func()->void: spriteArray.append(sprite)
	)
