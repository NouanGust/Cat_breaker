extends Node2D

@export var brick_scene: PackedScene 

@export var start_pos_x: float = 60.0
@export var start_pos_y: float = 50.0
@export var spacing_x: float = 60.0
@export var spacing_y: float = 40.0
@export var drop_interval: float = 0.5 

var level_layout = [
	[1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1],
	[0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0],
	[0, 0, 1, 1, 1, 1, 1, 1, 1, 0, 0],
	[0, 0, 0, 1, 1, 1, 1, 1, 0, 0, 0], 
	[0, 0, 0, 0, 1, 1, 1, 0, 0, 0, 0], 
	[0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0] 
]

# Nova estrutura: Uma lista que armazena as listas de cada linha
var rows_queue: Array = []
var drop_timer: float = 0.0

func _ready() -> void:
	generate_grid()

func generate_grid() -> void:
	# Lemos de baixo para cima
	for row_index in range(level_layout.size() - 1, -1, -1):
		var row_data = level_layout[row_index]
		var current_row_bricks: Array = [] # Lista temporária para a linha atual
		
		for col_index in range(row_data.size()):
			if row_data[col_index] == 1:
				var brick = brick_scene.instantiate()
				var pos_x = start_pos_x + (col_index * spacing_x)
				var pos_y = start_pos_y + (row_index * spacing_y)
				brick.position = Vector2(pos_x, pos_y)
				
				add_child(brick)
				current_row_bricks.append(brick)
		
		# Se a linha não estiver vazia, adicionamos ela na nossa fila de linhas
		if not current_row_bricks.is_empty():
			rows_queue.append(current_row_bricks)

func _process(delta: float) -> void:
	# Limpa linhas vazias do topo da fila (caso todos os tijolos dela já tenham caído)
	while not rows_queue.is_empty() and rows_queue.front().is_empty():
		rows_queue.pop_front()

	if rows_queue.is_empty():
		return
		
	drop_timer -= delta
	if drop_timer <= 0.0:
		drop_random_brick_from_current_row()
		drop_timer = drop_interval

func drop_random_brick_from_current_row() -> void:
	# Pega a linha mais baixa que ainda tem tijolos
	var current_row = rows_queue.front()
	
	# Escolhe um índice aleatório dentro do tamanho atual dessa linha
	var rand_idx = randi() % current_row.size()
	
	# Remove o tijolo escolhido da lista para ele não ser escolhido de novo
	var chosen_brick = current_row.pop_at(rand_idx)
	
	# Ativa o efeito de tremor antes da queda
	if is_instance_valid(chosen_brick):
		chosen_brick.start_shake()
