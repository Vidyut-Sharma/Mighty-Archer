extends Area2D
func _on_body_entered(body):
	if body.name == "player":
		
		$AudioStreamPlayer2D.playing = true
		body.arrows = 3
		body.update_arrows()
		$AnimatedSprite2D.play("level finish")
		await$AnimatedSprite2D.animation_finished
		
		
		$"../../player/Camera2D2/CanvasLayer/Jump boost".text = " Arrows refilled!!"
		await get_tree().create_timer(2.0).timeout
		$"../../player/Camera2D2/CanvasLayer/Jump boost".text = ""
		queue_free()


#o lala !
