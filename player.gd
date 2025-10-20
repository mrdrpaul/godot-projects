extends CharacterBody2D

signal hit
signal abilityOne
signal abilityTwo

@export var sword_scene : PackedScene
@export var cannon_ball_scene : PackedScene

@export var speed = 250
@export var jumpVelocity = -300

var screen_size
var ability_one_cooldown = false
var ability_two_cooldown = false
var is_double_jump = false
var is_mounted = true

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _ready():
	screen_size = get_viewport_rect().size

func _physics_process(delta):
	#var velocity = Vector2.ZERO
	
	if not is_on_floor():
		velocity.y += gravity * delta
	else:
		is_double_jump = false
	
	if Input.is_action_just_pressed("jump") and (is_on_floor() or not is_double_jump):
		if not is_on_floor():
			is_double_jump = true
		velocity.y =jumpVelocity

	var direction = Input.get_axis("move_left","move_right") 
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x,0,speed)
	
	move_and_slide()
	
	if Input.is_action_just_pressed("mount"):
		if is_mounted:
			is_mounted = false
			$raft.hide()
			$raftCollision.hide()
		else:
			is_mounted = true
			$raft.show()
			$raftCollision.show()
		
	if Input.is_action_just_pressed("ability_one"):
		abilityOne.emit()
	if Input.is_action_just_pressed("ability_two"):
		abilityTwo.emit()
	
	position = position.clamp(Vector2.ZERO,screen_size)
	
	if velocity.x != 0:
		# need to flip comparasion to ">" if player sprite by default faces left
		$Sprite2D.flip_h = velocity.x < 0
		$raft.flip_h = velocity.x > 0




func _on_body_entered(body: Node2D) -> void:
	print("Ouch!")
	$CollisionShape2D.set_deferred("disabled",true)
	await get_tree().create_timer(1.5).timeout
	$CollisionShape2D.set_deferred("disabled",false)
	print("Back in the Fight!")


func _on_ability_one() -> void:
	
	if ability_one_cooldown == true or is_on_floor():
		pass
	else:
		ability_one_cooldown = true
		$HUD.ability_message("Sword Surfer Casted!")
		print("Casting Sword Rain")
		var sword = sword_scene.instantiate()

		var attackDirection
		if $Sprite2D.flip_h == true:
			sword.rotation=deg_to_rad(180)
			attackDirection = -300
		else:
			attackDirection=300
			
		var velocity = Vector2(attackDirection,0)
		sword.linear_velocity=velocity.rotated(0)
		sword.position = Vector2(0, $Sprite2D.position.y+45)
		add_child(sword)
		await get_tree().create_timer(2.2).timeout
		ability_one_cooldown = false
	
	


func _on_ability_two() -> void:
	if ability_two_cooldown == true:
		pass
	else:
		ability_two_cooldown = true
		$HUD.ability_message("Fire Away!")
		
		var cannonBall = cannon_ball_scene.instantiate()
		
		var attackDirection
		if $Sprite2D.flip_h == true:
			attackDirection = -600
		else:
			attackDirection=600
		var velocity = Vector2(attackDirection, 0)
		cannonBall.linear_velocity = velocity
		cannonBall.position = Vector2(0,$Sprite2D.position.y-45)
		add_child(cannonBall)
		await get_tree().create_timer(3).timeout
		ability_two_cooldown = false
		
		
