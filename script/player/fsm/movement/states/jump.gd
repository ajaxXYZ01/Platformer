extends State

@onready var player : CharacterBody2D = $"../.."

@export var max_jump_height : float # in pixels

func enter():
	player.velocity.y = -sqrt(2 * player.gravity * max_jump_height)

func update(delta_time : float):
	pass

func physics_update(delta_time : float):
	
	var direction : float = Input.get_axis("Left", "Right")
	player.velocity.x = direction * player.speed
	
	if Input.is_action_just_released("Jump") and player.velocity.y < 0:
		player.velocity.y *= 0.25
	
	if player.velocity.y > 0:
		transition.emit(self, "Fall")
	

func exit():
	pass
