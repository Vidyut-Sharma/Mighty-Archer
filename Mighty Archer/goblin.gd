extends Area2D
var direction = 1
const SPEED = 60
var health = 90
signal jump_boost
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
		body.take_damage(40)
		$"../../player/Camera2D2".screen_shake(3,1)
		$AnimatedSprite2D.play("attack")
		await$AnimatedSprite2D.animation_finished
		


# Arrow hit
func take_damage(amount):
	health -= (amount)
	
	if health <= 0 :
		$AnimatedSprite2D.play("dead")
		await $AnimatedSprite2D.animation_finished 
		queue_free()
		jump_boost.emit()
		
		
		$"../../player/Camera2D2/CanvasLayer/Jump boost".text= "JUMP BOOST UNLOCKED!!!" 
		await get_tree().create_timer(2.0).timeout
		$"../../player/Camera2D2/CanvasLayer/Jump boost".visible = false
	else :
		$AnimatedSprite2D.play("hit")
		
		
