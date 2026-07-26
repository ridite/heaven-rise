extends PathFollow2D

@export var SPEED: float = 50
@export var should_loop: bool = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	loop = should_loop
	rotation = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	progress += SPEED * delta
