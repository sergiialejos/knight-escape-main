extends Area2D

@export var damage = 20

@onready var sfx_attack = $AttackSfx
@onready var life_timer = $LifeTimer   

func _ready():
	body_entered.connect(_on_body_entered)

	var sprite = $AnimatedSprite2D
	sprite.play("default")

	if sfx_attack and sfx_attack.stream:
		sfx_attack.play()

	life_timer.timeout.connect(_on_life_timeout)  
	life_timer.start()                            

func _on_body_entered(body):
	if body.has_method("take_damage"):
		body.take_damage(damage)

func _on_life_timeout():
	queue_free()
