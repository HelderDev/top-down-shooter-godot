extends Control
class_name UI

@onready var score_label = $VBoxContainer/ScoreLabel
@onready var health_bar = $VBoxContainer/HealthBar
@onready var game_over_panel = $GameOverPanel
@onready var final_score_label = $GameOverPanel/VBoxContainer/FinalScoreLabel
@onready var restart_button = $GameOverPanel/VBoxContainer/RestartButton

var player: Player

func _ready():
	print("UI: Iniciando...")
	
	# Debug: verificar se os nós da UI foram encontrados
	print("UI: ScoreLabel encontrado: ", score_label != null)
	print("UI: HealthBar encontrado: ", health_bar != null)
	print("UI: GameOverPanel encontrado: ", game_over_panel != null)
	print("UI: RestartButton encontrado: ", restart_button != null)
	
	if game_over_panel:
		game_over_panel.visible = false
		print("UI: GameOverPanel ocultado")
	if restart_button:
		restart_button.pressed.connect(_on_restart_button_pressed)
		print("UI: RestartButton conectado")
	
	# Encontrar o player - aguardar um frame para garantir que todos os nós estejam carregados
	await get_tree().process_frame
	player = get_tree().get_first_node_in_group("player")
	print("UI: Player encontrado: ", player != null)
	if player:
		player.health_changed.connect(_on_player_health_changed)
		_on_player_health_changed(player.health)
		print("UI: Sinais do player conectados")
	else:
		print("UI: ERRO - Player não encontrado!")

func update_score(new_score: int):
	if score_label:
		score_label.text = "Score: " + str(new_score)

func _on_player_health_changed(new_health: int):
	if health_bar:
		health_bar.value = new_health

func show_game_over(final_score: int):
	if game_over_panel:
		game_over_panel.visible = true
	if final_score_label:
		final_score_label.text = "Final Score: " + str(final_score)

func _on_restart_button_pressed():
	get_tree().reload_current_scene()
