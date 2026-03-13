extends CharacterBody2D

@export var walk_speed = 200
@export var gravity = 200.0
@export var jump_speed = -200
@export var is_crouch = false

var idle_rect = Rect2(9,14,63,96)
var crouch_rect = Rect2(248,26,66,84)

var idle_size = Vector2(63,96)
var crouch_size = Vector2(66,84)

@onready var sprite:Sprite2D = get_node("Sprite2D")
@onready var collision:CollisionShape2D = get_node("CollisionShape2D")
@onready var anim:AnimationPlayer = get_node("AnimationPlayer")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta):
	velocity.y += delta * gravity
	
	if is_on_floor() and Input.is_action_just_pressed('ui_up'):
		velocity.y = jump_speed
		
	if Input.is_action_pressed('ui_down'):
		anim.stop()
		sprite.set_region_rect(crouch_rect)
		collision.shape.size = crouch_size
		is_crouch = true
		walk_speed = 100
	elif sprite.get_region_rect() == crouch_rect:
		sprite.set_region_rect(idle_rect)
		collision.shape.size = idle_size
		is_crouch = false
		walk_speed = 200
		
	if Input.is_action_pressed("ui_left"):
		velocity.x = -walk_speed
		sprite.flip_h = true
		if not is_crouch and is_on_floor():
			anim.play("walk")
	elif Input.is_action_pressed("ui_right"):
		velocity.x =  walk_speed
		sprite.flip_h = false
		if not is_crouch and is_on_floor():
			anim.play("walk")
	else:
		velocity.x = 0
		if not is_crouch:
			anim.stop()

	# "move_and_slide" already takes delta time into account.
	move_and_slide()
