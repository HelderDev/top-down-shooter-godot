extends CharacterBody2D
class_name Player

@export var speed: float = 200.0
@export var rotation_speed: float = 5.0
@export var shoot_cooldown: float = 0.2

var can_shoot: bool = true
var health: int = 100
var max_health: int = 100

@onready var bullet_scene = preload("res://scenes/Bullet.tscn")
@onready var shoot_timer = $ShootTimer
@onready var sprite = $Sprite2D
@onready var collision_shape = $CollisionShape2D

signal health_changed(new_health)
signal player_died

func _ready():
	shoot_timer.wait_time = shoot_cooldown
	shoot_timer.timeout.connect(_on_shoot_timer_timeout)
	
	# Gerar sprite do player
	if sprite:
		var texture = SpriteGenerator.create_triangle_sprite(Vector2(32, 32), Color(0, 0.5, 1))
		sprite.texture = texture

func _physics_process(delta):
	handle_movement(delta)
	handle_rotation()
	handle_shooting()

func handle_movement(delta):
	var input_vector = Vector2.ZERO
	
	if Input.is_action_pressed("move_up"):
		input_vector.y -= 1
	if Input.is_action_pressed("move_down"):
		input_vector.y += 1
	if Input.is_action_pressed("move_left"):
		input_vector.x -= 1
	if Input.is_action_pressed("move_right"):
		input_vector.x += 1
	
	# Normalizar o vetor para movimento diagonal consistente
	if input_vector.length() > 0:
		input_vector = input_vector.normalized()
	
	velocity = input_vector * speed
	move_and_slide()

func handle_rotation():
	# Rotacionar o player na direção do mouse
	var mouse_pos = get_global_mouse_position()
	var direction = (mouse_pos - global_position).normalized()
	var target_rotation = atan2(direction.y, direction.x)
	
	# Interpolar suavemente para a rotação alvo
	rotation = lerp_angle(rotation, target_rotation, rotation_speed * get_process_delta_time())

func handle_shooting():
	if Input.is_action_pressed("shoot") and can_shoot:
		shoot()

func shoot():
	if bullet_scene:
		var bullet = bullet_scene.instantiate()
		get_parent().add_child(bullet)
		bullet.global_position = global_position
		bullet.rotation = rotation
		bullet.direction = Vector2(cos(rotation), sin(rotation))
		
		can_shoot = false
		shoot_timer.start()

func _on_shoot_timer_timeout():
	can_shoot = true

func take_damage(damage: int):
	health -= damage
	health = max(0, health)
	health_changed.emit(health)
	
	if health <= 0:
		die()

func die():
	player_died.emit()
	queue_free()

func heal(amount: int):
	health += amount
	health = min(max_health, health)
	health_changed.emit(health)
