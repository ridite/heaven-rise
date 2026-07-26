extends Control
@onready var time_label: Label = $VBoxContainer/TimeLabel
@onready var delivered_label: Label = $VBoxContainer/DeliveredLabel

func _ready() -> void:
	var time_ms: float = GameManager.get_elapsed_ms()
	var delivered: int = GameManager.delivered
	time_label.text = "Time taken: " + str(time_ms/1000)
	delivered_label.text = "Deliveries done: "+ str(delivered)

func format_time(ms: int) -> String:
	var minutes = ms / 60000
	var seconds = (ms % 60000) / 1000
	var milliseconds = ms % 1000

	return "%02d:%02d.%03d" % [minutes, seconds, milliseconds]
