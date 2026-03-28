extends FSM

func _ready() -> void:
	super()

func _process(delta: float) -> void:
	super(delta)

func _physics_process(delta: float) -> void:
	super(delta)
	$"../Debug/Current State".text = current_state.name
	
