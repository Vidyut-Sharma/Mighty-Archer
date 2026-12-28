extends Area2D
func _on_body_entered(body):
	if body.name == "player":
		
		$AudioStreamPlayer2D.playing = true
		Global.arrows += 6
		$AnimatedSprite2D.play("level finish")
		await$AnimatedSprite2D.animation_finished
		print(Globals.arrows)
		queue_free()


#o lala !
