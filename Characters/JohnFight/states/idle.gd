extends State

func enter(extra_data: Dictionary = {}) -> void:
	p.character_anim.idle()

func physics_update(delta: float) -> void:
	p.velocity.x = 0
	
	if DirectionInput.forward_pressed(p):
		_forward_dir_pressed_handling(delta)
	
	if DirectionInput.backward_pressed(p):
		_back_dir_pressed_handling(delta)
	
	_down_directions_pressed_handling(delta)
	
	p.grounded_attacks_handle()
	
	if DirectionInput.upward_dir_pressed(p) and p.is_on_floor():
		state_machine.change_state("JumpStartup")

func _down_directions_pressed_handling(delta: float) -> void:
	if DirectionInput.is_input_down(p, p.input_reader.current_dir):
		state_machine.change_state("Crouch")
	elif DirectionInput.down_forward_pressed(p):
		state_machine.change_state("CrouchForward")
	elif DirectionInput.down_backward_pressed(p):
		state_machine.change_state("CrouchBack")

func _forward_dir_pressed_handling(delta: float) -> void:
	if DirectionInput.forward_dash(p):
		state_machine.change_state("ForwardGroundDash")
	else:
		state_machine.change_state("Forward")

func _back_dir_pressed_handling(delta: float) -> void:
	if DirectionInput.back_dash(p):
		state_machine.change_state("BackGroundDash")
	else:
		state_machine.change_state("Back")
