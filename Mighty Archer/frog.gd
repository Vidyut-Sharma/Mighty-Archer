extends Area2D
var direction = 1
var speed = 20
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass #ace with function body.
func _process(delta: float) -> void:
	position.x += direction * speed * delta
	position.y += direction * delta
	
func _on_timer_timeout() -> void:
	direction *= -1
	$AnimatedSprite2D.play("jump")
	$AnimatedSprite2D.flip_h = !$AnimatedSprite2D.flip_h
