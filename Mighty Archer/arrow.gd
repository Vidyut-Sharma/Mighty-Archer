extends Area2D


var speed = 400
var damage = 20
func _ready():
	$AnimatedSprite2D.play('default')
	$AudioStreamPlayer2D.play()

func _process(delta) :
	position.x += speed*delta
	
