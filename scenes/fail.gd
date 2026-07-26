extends Control

@onready var label: Label = $Label

func _ready():
	await type_text("You will never go to heaven")
func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func _on_button_2_pressed() -> void:
	get_tree().quit()


func type_text(text: String) -> void:
	label.text = text
	label.visible_characters = 0

	for i in text.length():
		label.visible_characters += 1
		await get_tree().create_timer(0.03).timeout
