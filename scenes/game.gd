extends Node2D
@onready var color_rect: ColorRect = $ColorRect3
@onready var player: Player = $Player
@onready var color_rect_3: ColorRect = $ColorRect3
@onready var fail_rect: ColorRect = $fail_rect
@onready var fail_sprite: Node2D = $fail_sprite
@onready var label: Label = $text_node/Label

var game_over: bool = false
var game_started: bool = false

var float_tween: Tween

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameManager.game_failed.connect(_on_game_failed)
	GameManager.game_won.connect(_on_game_won)
	color_rect_3.visible = false
	color_rect_3.modulate.a = 0
	fail_rect.visible = false
	fail_rect.modulate.a = 0

func _process(delta: float) -> void:
	if not game_started and Input.is_action_just_pressed("dash"):
		GameManager.start_game()
		label.visible = false
		game_started = true
	
	start_floating()
		

func start_floating() -> void:
	if float_tween and float_tween.is_valid():
		return

	float_tween = create_tween().set_loops()
	float_tween.set_trans(Tween.TRANS_SINE)
	float_tween.set_ease(Tween.EASE_IN_OUT)

	float_tween.tween_property(label, "position:y", -3.0, 1.0)
	float_tween.tween_property(label, "position:y", 0.0, 1.0)

func _on_game_failed() -> void:
	if game_over: return
	game_over = true

	get_tree().call_group("gameplay", "disable")
	player.visible = false
	fail_sprite.position = player.position
	fail_rect.visible = true

	var t := create_tween()
	t.parallel().tween_property(fail_rect, "modulate:a", 1.0, 0.4)
	t.parallel().tween_property(fail_sprite, "rotation_degrees", randf_range(-50.0, 50.0), 0.9)
	t.parallel().tween_property(fail_sprite, "global_position:y", get_viewport_rect().size.y + 300.0, 0.9).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)

	await t.finished
	color_rect.visible = true
	var tween = get_tree().create_tween()
	tween.tween_property(color_rect, "modulate:a", 1.0, 0.5)
	await tween.finished

	get_tree().change_scene_to_file("res://scenes/fail.tscn")

func _on_game_won():
	if game_over:
		return
	game_over = true
	get_tree().call_group("gameplay", "disable")
	await get_tree().create_timer(0.1).timeout
	var tween = get_tree().create_tween()
	color_rect.visible = true
	tween.tween_property(color_rect, "modulate:a", 1.0, 0.5)
	await tween.finished
	get_tree().change_scene_to_file("res://scenes/won.tscn")
