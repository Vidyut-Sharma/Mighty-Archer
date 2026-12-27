extends CharacterBody2D
@export var speed: float = 130
@onready var player: CharacterBody2D = $"../player"
@export var gravity:float = 1200
@export var gob_health : int = 100
var is_following = false
var direction = 1
var sound_play = false
var is_attack = false
func _ready() -> void:
	pass
	


func _on_detection_area_body_entered(body: Node2D) -> void:
	if body.name ==  "player":
		if sound_play ==false:
			$AudioStreamPlayer2D.play()
			$"../player/Camera2D2".screen_shake(2, 150)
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
	
	
	if is_attack == false :
		if velocity.x == 0:
			$Area2D/AnimatedSprite2D.play("idle")
		else:
			$Area2D/AnimatedSprite2D.play("run")
	if direction == -1:
		$Area2D/AnimatedSprite2D.flip_h = true
	if direction == 1:
		$Area2D/AnimatedSprite2D.flip_h = false
		
			


func _on_area_2d_body_entered(body: Node2D) -> void:  # the goblins main small body
	if body.name == "player":
		is_attack = true
		Global.health -= 20
		$Area2D/AnimatedSprite2D.play("attack")
		$sword.play()
	

func take_damage(damage:int):
	gob_health -= damage
	if gob_health <= 0 :
		queue_free()
	
