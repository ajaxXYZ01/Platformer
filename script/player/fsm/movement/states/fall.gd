extends State

@onready var player : CharacterBody2D = $"../.."

func enter():
	pass

func _process(delta: float) -> void:
	pass

func physics_update(delta_time : float):
	
	var direction : float = Input.get_axis("Left", "Right")
	player.velocity.x = direction * player.speed
	
	if player.is_on_floor():
		transition.emit(self, "Land")
	

func exit():
	pass
