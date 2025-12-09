extends Area2D

@export var experience_amount := 10

@onready var pickup_sfx = $PickupSfx
@onready var sprite = $Sprite2D
@onready var collision = $CollisionShape2D

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if not body.has_method("gain_experience"):
		return

	# 1) Dar experiencia
	body.gain_experience(experience_amount)

	# 2) Desaparecer visualmente
	if sprite:
		sprite.visible = false

	# 3) Desactivar la colisión PERO en diferido
	if collision:
		collision.set_deferred("disabled", true)

	# 4) Reproducir sonido y esperar a que termine
	if pickup_sfx and pickup_sfx.stream:
		pickup_sfx.play()
		await pickup_sfx.finished

	# 5) Eliminar la gema
	queue_free()
