extends CharacterBody2D
class_name Enemy

@export var speed: float = 100.0
@export var health: int = 50
@export var damage: int = 20
@export var attack_cooldown: float = 1.0
@export var detection_range: float = 200.0

var max_health: int
var player: Player
var can_attack: bool = true
var is_dead: bool = false

@onready var attack_timer = $AttackTimer
@onready var sprite = $Sprite2D
@onready var collision_shape = $CollisionShape2D

signal enemy_died
signal enemy_attacked_player

func _ready():
	max_health = health
	attack_timer.wait_time = attack_cooldown
	attack_timer.timeout.connect(_on_attack_timer_timeout)
	
	# Encontrar o player
	player = get_tree().get_first_node_in_group("player")
	
	# Gerar sprite do inimigo
	if sprite:
		var texture = SpriteGenerator.create_square_sprite(Vector2(24, 24), Color(1, 0, 0))
		sprite.texture = texture

func _physics_process(delta):
	if is_dead:
		return
		
	handle_movement(delta)
	handle_attack()

func handle_movement(delta):
	if not player:
		return
		
	var distance_to_player = global_position.distance_to(player.global_position)
	
	# Se o player está dentro do alcance de detecção, mover em direção a ele
	if distance_to_player <= detection_range:
		var direction = (player.global_position - global_position).normalized()
		velocity = direction * speed
		
		# Rotacionar o inimigo na direção do movimento
		if direction.length() > 0:
			rotation = atan2(direction.y, direction.x)
	else:
		velocity = Vector2.ZERO
	
	move_and_slide()

func handle_attack():
	if not player or not can_attack:
		return
		
	var distance_to_player = global_position.distance_to(player.global_position)
	
	# Se está próximo o suficiente, atacar
	if distance_to_player <= 30.0:
		attack_player()

func attack_player():
	if player and can_attack:
		player.take_damage(damage)
		enemy_attacked_player.emit()
		can_attack = false
		attack_timer.start()

func _on_attack_timer_timeout():
	can_attack = true

func take_damage(damage_amount: int):
	if is_dead:
		return
		
	health -= damage_amount
	health = max(0, health)
	
	# Efeito visual de dano (piscar)
	modulate = Color.RED
	var tween = create_tween()
	tween.tween_property(self, "modulate", Color.WHITE, 0.1)
	
	if health <= 0:
		die()

func die():
	if is_dead:
		return
		
	is_dead = true
	enemy_died.emit()
	
	# Efeito de morte
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2.ZERO, 0.3)
	tween.tween_callback(queue_free)
