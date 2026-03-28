extends CharacterBody2D

@export var gravity : float = 1000
@export var max_fall_speed : float = 1000
@export var speed : float = 250

var cayote_time := 0.1
var cayote_timer := 0.0

var jump_buffer_time := 0.1
var jump_buffer_timer := 0.0

var direction : float
var last_horizonal_direction : float

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	
	var direction = Input.get_axis("Left", "Right")
	
	if direction != 0:
		last_horizonal_direction = direction
	
	# Cayote time
	if is_on_floor():
		cayote_timer = cayote_time
	else:
		cayote_timer -= delta
	
	# Jump buffer
	if Input.is_action_just_pressed("Jump"):
		jump_buffer_timer = jump_buffer_time
	else:
		jump_buffer_timer -= delta
	
	if not is_on_floor():
		velocity.y += gravity * delta
		velocity.y = min(velocity.y, max_fall_speed)
	
	move_and_slide()
	

func can_jump():
	return cayote_timer > 0 and jump_buffer_timer > 0

func _on_fall_respawn_body_entered(body: Node2D) -> void:
	global_position.y = -2000
