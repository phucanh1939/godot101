extends Node2D

class_name Enemy

@export var speed := 2.5
@export var detroy_after := 5
@export var health: int = 100

signal health_changed(enemy: Enemy, old_value: int, new_value: int)

var direction := Vector2.ZERO
var half_width := 0
var half_height := 0
var timer: Timer = null

func _ready() -> void:
	_read_screen_size()
	_init_direction()
	_init_timer()

func _process(delta: float) -> void:
	_move(delta)

func _read_screen_size() -> void:
	var screen_size = get_viewport_rect().size
	half_width = screen_size.x * 0.5
	half_height = screen_size.y * 0.5
	
func _init_direction() -> void:
	direction = Vector2(randf_range(-1, 1), randf_range(-1, 1)).normalized()

func _init_timer() -> void:
	timer = get_node("Timer")
	timer.wait_time = detroy_after
	timer.one_shot = true
	timer.timeout.connect(_destroy)
	timer.start()

func _move(_delta: float) -> void:
	position += speed * direction
	if (position.x >= half_width) or (position.x <= -half_width):
		direction.x *= -1
	if (position.y >= half_height) or (position.y <= -half_height):
		direction.y *= -1

func _take_damage(damage: int) -> void:
	var old_health = health
	health = max(health - damage, 0)
	health_changed.emit(self, old_health, health)
	if (health <= 0):
		_die()

func _die() -> void:
	EnemyEvents.enemy_died.emit(self)
	_destroy()

func _destroy() -> void:
	queue_free()

func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		_take_damage(35);
