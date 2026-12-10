extends Area2D


var speed = 400

func _ready():
	$AnimatedSprite2D.play('default')


func _process(delta) :
	position.x += speed*delta
	
func _on_area_entered(area):
	if area.has_method("take_damage"):
		area.take_damage(50)
		queue_free()
