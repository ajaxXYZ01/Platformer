extends Node
class_name FSM # Finite State Machine

@export var initial_state : State

# States must be children of the node which has this script
var states : Dictionary = {}
var current_state : State

func _ready() -> void:
	
	for state in get_children():
		if state is State:
			states[state.name.to_lower()] = state
			state.transition.connect(on_state_transition)
	
	if initial_state:
		current_state = initial_state
		current_state.enter()
	

func _process(delta: float) -> void:
	
	if current_state:
		current_state.update(delta)
	

func _physics_process(delta: float) -> void:
	
	if current_state:
		current_state.physics_update(delta)
	

func on_state_transition(current_state : State, new_state_name : String):
	
	if self.current_state != current_state:
		return
	
	var new_state : State = states.get(new_state_name.to_lower())
	if !new_state:
		return
	
	if current_state:
		current_state.exit()
	
	self.current_state = new_state
	self.current_state.enter()
	
