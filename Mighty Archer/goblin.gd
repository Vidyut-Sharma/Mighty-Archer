extends Area2D
var direction = 1
const SPEED = 70
var health = 100
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x += direction * SPEED * delta

func _on_timer_timeout() -> void:
	direction *= -1
	$AnimatedSprite2D.play("run")
	$AnimatedSprite2D.flip_h = !$AnimatedSprite2D.flip_h



func _on_body_entered(body: Node2D) -> void:
	if body.name == "player" :
		$AnimatedSprite2D.play("attack")
		await$AnimatedSprite2D.animation_finished
		body.take_damage(40)


# Arrow hit
func take_damage(amount):
	health -= (amount)
	
	if health <= 0 :
		$AnimatedSprite2D.play("dead")
		await $AnimatedSprite2D.animation_finished 
		
		queue_free()
	else :
		$AnimatedSprite2D.play("hit")
		
		
