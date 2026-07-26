extends Area2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

@export var radius: float = 15.0:
	set(value):
		radius = value
		if is_node_ready():
			update_radius()

@export var dash_length: float = 4.0
@export var gap_length: float = 4.0
@export var line_width: float = 0.5
@export var line_color: Color = Color.CADET_BLUE

func update_radius() -> void:
	var circle := collision_shape_2d.shape as CircleShape2D
	circle.radius = radius
	queue_redraw()
		
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_radius()

func _draw() -> void:
	var circle := collision_shape_2d.shape as CircleShape2D
	
	if not circle:
		return
		
	var dash_count: int = int((TAU * radius)/(dash_length + gap_length))
	var angle_per_segment: float = TAU / dash_count
	var dash_angle: float = angle_per_segment * (dash_length/(dash_length + gap_length))
	
	for i in range(dash_count):
		var start_angle: float = i * angle_per_segment
		var end_angle: float = start_angle + dash_angle
		
		draw_arc(Vector2.ZERO, radius, start_angle, end_angle, 8, line_color, line_width, true)
