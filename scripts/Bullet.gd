extends Area2D
class_name Bullet

@export var speed: float = 500.0
@export var damage: int = 25
@export var lifetime: float = 3.0

var direction: Vector2 = Vector2.RIGHT

@onready var collision_shape = $CollisionShape2D
@onready var lifetime_timer = $LifetimeTimer

func _ready():
	lifetime_timer.wait_time = lifetime
	lifetime_timer.timeout.connect(_on_lifetime_timeout)
	
	# Conectar sinal de área entrou
	area_entered.connect(_on_area_entered)
	body_entered.connect(_on_body_entered)
	
	# Gerar sprite do projétil
	var sprite = $Sprite2D
	if sprite:
		var texture = SpriteGenerator.create_circle_sprite(4, Color(1, 1, 0))
		sprite.texture = texture

func _physics_process(delta):
	# Mover o projétil na direção especificada
	global_position += direction * speed * delta

func _on_lifetime_timeout():
	queue_free()

func _on_area_entered(area):
	# Verificar se é um inimigo
	if area.get_parent() is Enemy:
		var enemy = area.get_parent()
		enemy.take_damage(damage)
		queue_free()

func _on_body_entered(body):
	# Verificar se é um inimigo
	if body is Enemy:
		body.take_damage(damage)
		queue_free()
