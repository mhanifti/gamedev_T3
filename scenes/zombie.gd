extends CharacterBody2D

@export var SPEED := 100
@onready var animation = $AnimatedSprite2D

@export var direction: int = 1 # -1 for left, 1 for right
var is_dead: bool = false
var is_waiting: bool = false

func _physics_process(delta: float) -> void:
	if is_dead:
		return

	if not is_on_floor():
		velocity.y += 980 * delta

	if not is_waiting:
		velocity.x = direction * SPEED
		
		move_and_slide()
		
		if is_on_wall():
			start_waiting()
	else:
		velocity.x = 0
		move_and_slide() 

func start_waiting() -> void:
	is_waiting = true
	velocity.x = 0
	animation.play("idle")
	direction *= -1 
	
	# Wait for 2 seconds
	await get_tree().create_timer(2.0).timeout
	
	if not is_dead:
		is_waiting = false
		animation.play("walk")
		animation.flip_h = (direction != 1)

func _on_top_area_body_entered(body: Node2D) -> void:
	if body.name.begins_with("Player") and not is_dead:
		die()

func die() -> void:
	is_dead = true
	velocity = Vector2.ZERO
	animation.play("dying")
	$AudioStreamPlayer2D.stream_paused = true
	$AudioZombieDie.playing = true
	
	
	# Disable all collisions safely
	set_collision_layer_value(1, false) 
	set_collision_mask_value(1, false)
	# If you have specific Area2Ds, disable their monitoring
	$TopArea.monitoring = false
	$SideArea.monitoring = false

func _on_side_area_body_entered(body: Node2D) -> void:
	if body.name.begins_with("Player") and not is_dead:
		# Teleport player to spawn
		body.global_position = Vector2(212, 234)
