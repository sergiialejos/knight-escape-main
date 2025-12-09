extends Node2D

var enemy_scene = preload("res://scenes/enemy.tscn")
var boss_scene  = preload("res://scenes/boss_enemy.tscn")

var player: CharacterBody2D = null
@onready var hud: Node = $HUD
@onready var enemy_spawner_timer: Timer = $EnemySpawnerTimer

var boss_spawned: bool = false


func _ready():
	_setup_player()

	enemy_spawner_timer.timeout.connect(_on_enemy_spawner_timer_timeout)
	
	if player and hud:
		player.health_changed.connect(hud.update_health)
		player.experience_changed.connect(hud.update_experience)

		if player.has_signal("level_changed"):
			player.level_changed.connect(hud.update_level_text)

		hud.update_health(player.hp)
		hud.update_experience(player.experience, player.experience_required)
		hud.update_level_text(player.level)
	else:
		print("Error: No se encuentra el nodo Player o el nodo HUD en la escena.")


func _process(_delta: float) -> void:
	# Aquí controlamos CUÁNDO sale el jefe
	if player and not boss_spawned and player.level >= 5:
		boss_spawned = true
		enemy_spawner_timer.stop()
		print("Spawneando jefe. Nivel del jugador: ", player.level)
		_spawn_boss()


func _setup_player():
	var base_player: CharacterBody2D = $Player

	if GameState.selected_player_scene != null:
		var new_player: CharacterBody2D = GameState.selected_player_scene.instantiate()
		new_player.global_position = base_player.global_position
		new_player.name = "Player"  # para que HUD / enemigos lo encuentren

		add_child(new_player)
		base_player.queue_free()

		player = new_player
	else:
		# Si entras directo a game.tscn sin pasar por el menú, usas el Player por defecto
		player = base_player


func _on_enemy_spawner_timer_timeout():
	if not player:
		return
	if boss_spawned:
		return  # si ya salió el jefe, no spawneamos más enemigos normales

	var enemy = enemy_scene.instantiate()

	var random_angle = randf() * TAU
	var distance = randf_range(400, 600)
	var spawn_pos = player.global_position + Vector2(cos(random_angle), sin(random_angle)) * distance

	enemy.global_position = spawn_pos
	add_child(enemy)


func _spawn_boss() -> void:
	if not player:
		return

	var boss = boss_scene.instantiate()
	add_child(boss)

	# Aparece muy cerca del jugador, arriba
	boss.global_position = player.global_position + Vector2(0, -50)

	if boss is Node2D:
		boss.z_index = 10

	print("Boss instanciado: ", boss.name, " en ", boss.global_position)
