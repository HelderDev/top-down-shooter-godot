extends Node2D
class_name GameManager

@export var enemy_scene: PackedScene
@export var spawn_interval: float = 2.0
@export var max_enemies: int = 10

var score: int = 0
var enemies_spawned: int = 0
var game_over: bool = false

@onready var player = $Player
@onready var spawn_timer = $SpawnTimer
@onready var ui = $UI
@onready var spawn_points = $SpawnPoints

func _ready():
	print("GameManager: Iniciando...")
	
	spawn_timer.wait_time = spawn_interval
	spawn_timer.timeout.connect(_on_spawn_timer_timeout)
	
	# Aguardar um frame para garantir que todos os nós estejam carregados
	await get_tree().process_frame
	
	# Debug: verificar se os nós foram encontrados
	print("GameManager: Player encontrado: ", player != null)
	print("GameManager: UI encontrada: ", ui != null)
	print("GameManager: SpawnPoints encontrados: ", spawn_points != null)
	
	# Conectar sinais do player
	if player:
		player.player_died.connect(_on_player_died)
		print("GameManager: Sinais do player conectados")
	else:
		print("GameManager: ERRO - Player não encontrado!")
	
	# Iniciar o timer de spawn
	spawn_timer.start()
	print("GameManager: Timer de spawn iniciado")

func _on_spawn_timer_timeout():
	if not game_over and enemies_spawned < max_enemies:
		spawn_enemy()

func spawn_enemy():
	if not enemy_scene or not spawn_points:
		return
		
	# Escolher um ponto de spawn aleatório
	var spawn_point = spawn_points.get_children().pick_random()
	if spawn_point:
		var enemy = enemy_scene.instantiate()
		add_child(enemy)
		enemy.global_position = spawn_point.global_position
		
		# Conectar sinais do inimigo
		enemy.enemy_died.connect(_on_enemy_died)
		enemy.enemy_attacked_player.connect(_on_enemy_attacked_player)
		
		enemies_spawned += 1

func _on_enemy_died():
	score += 10
	enemies_spawned -= 1
	if ui:
		ui.update_score(score)

func _on_enemy_attacked_player():
	# Player foi atacado, atualizar UI se necessário
	pass

func _on_player_died():
	game_over = true
	if ui:
		ui.show_game_over(score)
	spawn_timer.stop()

func restart_game():
	# Reiniciar o jogo
	get_tree().reload_current_scene()
