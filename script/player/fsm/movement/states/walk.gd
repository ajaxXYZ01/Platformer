extends State

@onready var player : CharacterBody2D = $"../.."

func enter():
	pass

func update(delta_time : float):
	pass

func physics_update(delta_time : float):
	
	var direction : float = Input.get_axis("Left", "Right")
	
	if direction == 0:
		transition.emit(self, "Idle")
		return
	
	player.velocity.x = direction * player.speed
	
	if player.can_jump():
		transition.emit(self, "Jump")
	

func exit():
	pass
