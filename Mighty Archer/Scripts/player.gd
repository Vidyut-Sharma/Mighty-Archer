extends CharacterBody2D
@export var arrow_scene: PackedScene
var fall_timer = 0.0
var health = 100
var jump_boost = false
const SPEED = 180.0
const JUMP_VELOCITY = -400
var alive = true
var is_hurt = false
var arrows = 3 # ooh the cool part. took me long enough to add this lol

func _ready():    #so the lable allready shows how mnay arrows it has
	update_arrows()
	update_health()
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if !alive :
		return
		
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_pressed("space") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	if Input.is_action_just_pressed("boost_jump") and is_on_floor() and jump_boost:
		velocity.y = JUMP_VELOCITY*1.5
		$"jump boost".playing = true
		jump_boost = false

		

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	if not is_hurt and ($AnimatedSprite2D.animation != "attack" or not $AnimatedSprite2D.is_playing() ):
		#used AI to debug this line ToT
		
		if not is_on_floor():
		
			$AnimatedSprite2D.play("jump")
			$jump.playing = true
			
		elif direction != 0:
			$AnimatedSprite2D.play("run")
			
			
		else:
			$AnimatedSprite2D.play("idle")
			$walk.playing = true
		
			
		#Attackkk!
	if Input.is_action_just_pressed("leftclk") and arrows >0:
		shoot()
		
		
	  # for the flipping thing. 
	if direction < 0:
		$AnimatedSprite2D.flip_h = true
	elif direction >0:
		$AnimatedSprite2D.flip_h = false
			
	if not is_on_floor():
		fall_timer += delta
	else:
		fall_timer = 0
	if fall_timer >3 :
		die()
	
	move_and_slide()




#this will make the sene reload after colission
func die() :
	alive= false
	$AnimatedSprite2D.play("dead")
	await$AnimatedSprite2D.animation_finished
	get_tree().reload_current_scene()




func take_damage(amount):
	if not alive or is_hurt:
		return
	
	health -= amount
	update_health()

	
	if health <= 0:
		die()
		return
		
	is_hurt = true
	
	$AnimatedSprite2D.play ( "hit")
	await $AnimatedSprite2D.animation_finished
	
	is_hurt= false
func update_health():
	$Camera2D2/CanvasLayer/Health.text = "Health : " + str(health) 
func update_arrows():
	$Camera2D2/CanvasLayer/Label.text = "Arrows : " + str(arrows) + "/3"
	
func shoot():
	
	if arrows<= 0 :
		return
	
	arrows -= 1
	update_arrows()
	
	
	$AnimatedSprite2D.play("attack")
	await $AnimatedSprite2D.animation_finished 
	$arrow.playing = true
	
	var arrow = arrow_scene.instantiate()
	get_parent().add_child(arrow)
	arrow.global_position = global_position
	
	if $AnimatedSprite2D.flip_h:
		arrow.speed = - 400
		arrow.scale.x = -1
	else :
		arrow.speed = 450
	
