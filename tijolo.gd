extends Area2D

@export var fall_speed: float = 300.0
@export var shake_duration: float = 0.35 # Tempo que ele fica tremendo
@export var shake_intensity: float = 3.0  # Força do tremor em pixels

# Nós e posições do Sprite
@onready var sprite: Sprite2D = $Sprite2D
var original_sprite_position: Vector2

# Estados do tijolo
var is_shaking: bool = false
var is_falling: bool = false
var shake_timer: float = 0.0

func _ready() -> void:
	# Guarda a posição original do sprite (geralmente Vector2(0,0))
	if sprite:
		original_sprite_position = sprite.position

func _process(delta: float) -> void:
	if is_shaking:
		process_shake(delta)
	elif is_falling:
		position.y += fall_speed * delta

# Gatilho inicial chamado pelo Spawner
func start_shake() -> void:
	is_shaking = true
	shake_timer = shake_duration

func process_shake(delta: float) -> void:
	shake_timer -= delta
	
	if shake_timer <= 0.0:
		# Fim do shake: reseta o sprite e começa a cair
		is_shaking = false
		sprite.position = original_sprite_position
		is_falling = true
	else:
		# Aplica um deslocamento aleatório no Sprite a cada frame
		var random_offset = Vector2(
			randf_range(-shake_intensity, shake_intensity),
			randf_range(-shake_intensity, shake_intensity)
		)
		sprite.position = original_sprite_position + random_offset

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
