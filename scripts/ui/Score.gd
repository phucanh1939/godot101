extends Label

var score = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	EnemyEvents.enemy_died.connect(_on_enemy_died)

func _on_enemy_died(enemy: Enemy) -> void:
	print("%s died!!" % enemy.name)
	score += 1
	_update_text()
	
func _update_text() -> void:
	text = "Score: " + str(score)
