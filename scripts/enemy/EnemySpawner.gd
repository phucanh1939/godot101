extends Node

@export var spawn_time := 1.0
@export var spawn_location := Vector2.ZERO
@export var spawn_root: Node
@export var enemy_scene: PackedScene

var timer: Timer
var count := 0

func _ready() -> void:
	_spawn_enemy()
	timer = $Timer
	timer.wait_time = spawn_time
	timer.timeout.connect(_spawn_enemy)
	timer.start()

func _spawn_enemy() -> void:
	var enemy: Enemy = enemy_scene.instantiate()
	spawn_root.add_child(enemy)
	enemy.position = spawn_location  # spawn at spawner location
	enemy.name = "Enemy_" + str(count)
	enemy.health_changed.connect(_on_enemy_health_changed)
	count += 1

func _on_enemy_health_changed(enemy: Enemy, old_value: int, new_value: int) -> void:
	print("%s health changed from %d to %d" % [enemy.name, old_value, new_value])
