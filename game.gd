extends Node2D

@onready var player: CharacterBody2D = $Player
@onready var camera: Camera2D = $Camera2D

func _ready() -> void:
	player.died.connect(_on_player_died)

func _process(_delta: float) -> void:
	if player and not player.is_dead:
		camera.position.x = player.position.x + 300

func _on_player_died() -> void:
	await get_tree().create_timer(0.7).timeout
	get_tree().reload_current_scene()
