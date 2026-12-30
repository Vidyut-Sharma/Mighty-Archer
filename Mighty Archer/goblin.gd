extends CharacterBody2D
@export var speed: float = 80
@onready var player: CharacterBody2D = $"../player"
@export var gravity:float = 1200
var gob_health = 100
var is_following = false
var direction = 1
var sound_play = false
var is_attack = false
var is_hurt = false


func _ready() -> void:
	pass

func _on_detection_area_body_entered(body: Node2D) -> void:
	if body.name ==  "player":
		if sound_play ==false:
			$AudioStreamPlayer2D.play()
			$"../player/Camera2D2".screen_shake(4, 150)
			$AnimationPlayer.play("inraged")
			sound_play= true
		is_following= true
		
		
		
		
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity*delta
	
	if is_following == true:
		if player.global_position.x > global_position.x:
			velocity.x = speed
			direction = 1
		elif player.global_position.x < global_position.x:
			velocity.x = -speed
			direction = -1
	else:
		velocity.x = 0 
	
	move_and_slide()
	
	
	if is_attack == false and is_hurt == false :
		if velocity.x == 0:
			$Area2D/AnimatedSprite2D.play("idle")
		else:
			$Area2D/AnimatedSprite2D.play("run")
	if direction == -1:
		$Area2D/AnimatedSprite2D.flip_h = true
	if direction == 1:
		$Area2D/AnimatedSprite2D.flip_h = false
	
	if Global.health == 80:
		$"../player/Camera2D2/CanvasLayer/heart_5".visible = false
		
	if Global.health == 60:
		$"../player/Camera2D2/CanvasLayer/heart_4".visible = false
		
	if Global.health == 40:
		$"../player/Camera2D2/CanvasLayer/heart_3".visible = false
		
	if Global.health == 20:
		$"../player/Camera2D2/CanvasLayer/heart_2".visible = false
	if gob_health == 60:
		speed = 100
	if gob_health == 20:
		speed = 120
	
			
			


func _on_area_2d_body_entered(body: Node2D) -> void:  # the goblins main small body
	if body.name == "player":
		is_attack = true
		Global.health -=20
		$Area2D/AnimatedSprite2D.play("attack")
		$sword.play()
		await $Area2D/AnimatedSprite2D.animation_finished
		is_attack  = false
	

func take_damage(damage:int):
	gob_health -= damage
	if gob_health <= 0 :
		is_following = false
		queue_free()
	



func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.scene_file_path.ends_with("arrow.tscn"):
		
		if is_hurt:
			return
		$hurt_.play()
		area.queue_free()
		print("arrow hit")
		is_hurt = true
		gob_health -= 40
		print("goblin health: ", gob_health)

		if gob_health <= 0:
			$Area2D/AnimatedSprite2D.play("dead")
			
			

			await $Area2D/AnimatedSprite2D.animation_finished
			
			queue_free()
			return

		$Area2D/AnimatedSprite2D.play("hit")

		await $Area2D/AnimatedSprite2D.animation_finished

		is_hurt = false
