extends Node
class_name StateMachine

@export var initial_state : State
@export var debug : Label

var current_state : State
var states : Dictionary = {}

func _ready() -> void:
	for child in get_children(true):
		if child is State:
			states[child.name.to_lower()] = child
			child.state_machine = self
		if child is BaseAttackState:
			child.initialize_attack_resource()
	
	if initial_state:
		change_state(initial_state.name.to_lower())

func _process(delta: float) -> void:
	if current_state:
		debug.text = str(current_state.name)
		current_state.update(delta)

func _physics_process(delta: float) -> void:
	if current_state:
		current_state.physics_update(delta)

func _input(event: InputEvent) -> void:
	if current_state:
		current_state.handle_input(event)

func change_state(new_state_name: String, extra_data: Dictionary = {}) -> void:
	if current_state:
		current_state.exit()
		if current_state is BaseAttackState:
			current_state.what_was_just_pressed(true)
	
	current_state = states.get(new_state_name.to_lower())
	
	if current_state:
		current_state.enter(extra_data)
		if current_state is BaseAttackState:
			current_state.what_was_just_pressed(true)
		if current_state is ProjectileAttackState:
			current_state.projectile_spawned = false
	
	current_state.frames_elapsed = 0
