extends State

@onready var player : CharacterBody2D = $"../.."

func enter():
	player.velocity.y = 0

func _process(delta: float) -> void:
	pass

func physics_update(delta_time : float):
	
	if not player.is_on_floor():
		transition.emit(self, "Fall")
	elif player.can_jump():
		transition.emit(self, "Jump")
	elif not Input.get_axis("Left", "Right") == 0:
		transition.emit(self, "Walk")
	else:
		transition.emit(self, "Idle")
	

func exit():
	pass
