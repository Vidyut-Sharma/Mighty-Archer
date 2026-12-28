extends CharacterBody2D

@export var SPEED: float = 300
@export var JUMP_VELOCITY: float = -400
@export var gravity: float = 1200
@export var arrow_scene: PackedScene
var can_double_jump = false
var jump_count = 0
var attack_animation: bool = false



func _physics_process(delta: float) -> void:
	
	if not is_on_floor():
		velocity.y += gravity *delta
	else:
		jump_count= 0
		
	var direction = Input.get_axis("left","right")
	
	velocity.x = direction*SPEED
	
	if Input.is_action_pressed("space"):
		if is_on_floor():
			velocity.y = JUMP_VELOCITY
			
			jump_count = 1
			
		elif can_double_jump and jump_count < 2:
			velocity.y = JUMP_VELOCITY
			jump_count += 1
		
	move_and_slide()                          
	#-------------------------------------------------Movement inputs and attack inputs.
	if not attack_animation:
	
		if velocity.x != 0 :
			$AnimatedSprite2D.play("run")
			
		else:
			$AnimatedSprite2D.play("idle")
			$walk.playing = true
		if velocity.y != 0:
			$AnimatedSprite2D.play("jump")
			
		if direction == -1:
			$AnimatedSprite2D.flip_h = true
		if direction == +1 :
			$AnimatedSprite2D.flip_h = false
		
		
		if Input.is_action_pressed("leftclk"):
			attack_animation=true
			$AnimatedSprite2D.play("attack")
			await $AnimatedSprite2D.animation_finished
			shoot() 
			attack_animation= false
			
			#-------------------------------------------Animations/sfx
			
		if Global.health <= 0:
			get_tree().change_scene_to_file("res://you_died.tscn")
			
			# --------End of Physics Process--------------
			
func shoot():
		if Global.arrows <= 0 :
			return
		var arrow = arrow_scene.instantiate()
		get_parent().add_child(arrow)
		arrow.global_position = global_position
				
		if $AnimatedSprite2D.flip_h:
			arrow.speed = -400
			arrow.scale.x = -1
		else:
			arrow.speed=400
					
		Global.arrows -= 1
				

	
		
			
		


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "player":
		get_tree().change_scene_to_file("res://you_died.tscn")
