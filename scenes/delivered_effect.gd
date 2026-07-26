extends Node2D

@export var duration := 0.40

@export var wave_count := 1
@export var wave_delay := 0.03

@export var max_radius := 20.0

@export var start_thickness := 2.0
@export var end_thickness := 0.5

@export var segments := 48

@export var color: Color = Color.YELLOW

var elapsed := 0.0

func _ready() -> void:
	randomize()

	set_process(false)
	visible = false

func play() -> void:
	elapsed = 0.0
	
	visible = true
	set_process(true)
		
func _process(delta: float) -> void:
	elapsed += delta
	queue_redraw()
	
	if elapsed > (duration + wave_delay) * wave_count:
		set_process(false)
		visible = false

func _draw() -> void:
	draw_waves()

func draw_waves() -> void:
	for i in range(wave_count):
		var local_time: float = elapsed - i * duration
		if local_time < 0.0:
			continue
			
		var t: float = clamp(local_time/duration, 0.0, 1.0)
		
		var radius := ease_out_cubic(t) * max_radius
		var thickness = lerp(start_thickness, end_thickness, t)
		var alpha := pow(1.0-t, 2.0)
		
		var points := PackedVector2Array()
				
		for s in range(segments+1):
			var angle: float = TAU * (float(s) / float(segments))
			points.append(Vector2.RIGHT.rotated(angle) * radius)
		
		draw_polyline(points, color * Color(1, 1, 1, alpha), thickness, true)

func ease_out_cubic(t: float) -> float:
	return 1 - pow(1-t, 3)
