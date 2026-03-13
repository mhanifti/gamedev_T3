extends CharacterBody2D

@export var SPEED := 200
@export var JUMP_SPEED := -400
@export var CLIMB_SPEED := -50
@export var GRAVITY := 1200
@export var IS_CRAWL := false
@export var IS_CLIMB := false
@export var can_climb := false

@onready var animplayer = $AnimatedSprite2D
@onready var coll_crouch = $CollisionCrawl
@onready var coll_stand = $CollisionStand

const UP = Vector2(0,-1)


func _get_input():
	var animation = "idle"
	if (Input.is_action_just_pressed("ui_up") and is_on_floor() and not can_climb):
		velocity.y = JUMP_SPEED
		IS_CLIMB = false
	
	if (Input.is_action_pressed("ui_up") and can_climb):
		IS_CLIMB = true
		velocity.y = CLIMB_SPEED
		animation = "climb"
	elif (can_climb):
		velocity.y = 0
		IS_CLIMB = false
		
	if Input.is_action_pressed("ui_down"):
		animation = "crawl"
		IS_CRAWL = true
		coll_crouch.disabled = false
		coll_stand.disabled = true
		SPEED = 50
	elif IS_CRAWL:
		SPEED = 200
		IS_CRAWL = false
		coll_crouch.disabled = true
		coll_stand.disabled = false
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		if (IS_CRAWL):
			animation = "crawl"
		elif (IS_CLIMB):
			animation = "climb"
		else:
			animation = "walk_right"
		velocity.x = direction * SPEED
		if direction>0:
			animplayer.flip_h = false
		else:
			animplayer.flip_h = true
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	if animplayer.animation != animation:
		animplayer.play(animation)
		
	move_and_slide()


func _physics_process(delta: float) -> void:
	if (not can_climb):
		velocity.y += delta*GRAVITY
	_get_input()
	move_and_slide()


func _on_ladder_area_body_entered(body: Node2D) -> void:
	if body.name.begins_with("Player"):
		can_climb = true


func _on_ladder_area_body_exited(body: Node2D) -> void:
	if body.name.begins_with("Player"):
		can_climb = false
