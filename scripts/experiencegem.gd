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

	body.gain_experience(experience_amount)

	if sprite:
		sprite.visible = false

	if collision:
		collision.set_deferred("disabled", true)

	if pickup_sfx and pickup_sfx.stream:
		pickup_sfx.play()
		await pickup_sfx.finished

	queue_free()
