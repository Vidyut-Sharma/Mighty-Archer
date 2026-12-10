extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_setup_level()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _setup_level() -> void:
	var enemies =$"Level 1".get_node_or_null("Enemies")
	if enemies :
		for enemy in enemies.get_children():
			enemy.player_died.connect(_on_player_died)
			

# Signal handel

func _on_player_died(body):
	body.die()
	print('PLAYER KILLED')
	
	
