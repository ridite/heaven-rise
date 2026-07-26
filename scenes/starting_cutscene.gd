extends Node2D
@onready var boss: Node2D = $boss
@onready var camera_2d: Camera2D = $Camera2D
@onready var ghost: Node2D = $ghost
@onready var timer: Timer = $Timer
@onready var label: Label = $Label
@onready var label_2: Label = $Label2
@onready var label_3: Label = $Label3
@onready var timer_2: Timer = $Timer2
@onready var label_4: Label = $text_node/Label

var count: int = 0
var skipped: bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	boss.walk()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_boss_screamed() -> void:
	camera_2d.trigger_shake()
	ghost.go_to_center()


func _on_ghost_centered() -> void:
	timer.start()


func _on_timer_timeout() -> void:
	if count >= 3:
		timer.stop()
		next()
	if count == 0:
		label.visible = true
		camera_2d.trigger_shake()
	elif count == 1:
		label_2.visible = true
		camera_2d.trigger_shake()
	elif count == 2:
		label_3.visible = true
		camera_2d.trigger_shake()
	count += 1
		

func next():
	if not skipped:
		await get_tree().create_timer(3).timeout
	get_tree().change_scene_to_file("res://scenes/game.tscn")

func _on_texture_button_pressed() -> void:
	skipped = true
	next()
