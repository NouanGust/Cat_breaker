extends Area2D

@export var fixed_y: float = 800.0
@export var margin: float = 16.0

var screen_width: float

func _ready() -> void:
	screen_width = get_viewport_rect().size.x
	position = Vector2(screen_width / 2.0, fixed_y)


func _process(delta: float) -> void:
	var mouse_x = get_global_mouse_position().x
	var clamped_x = clamp(mouse_x, margin, screen_width - margin)
	
	position = Vector2(clamped_x, fixed_y)
