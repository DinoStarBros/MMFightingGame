extends State

func enter(extra_data: Dictionary = {}) -> void:
	p.character_anim.play_crouch()

func physics_update(delta: float) -> void:
	if !DirectionInput.is_input_down(p, p.input_reader.current_dir):
		if DirectionInput.down_forward_pressed(p):
			state_machine.change_state("CrouchForward")
		elif DirectionInput.down_backward_pressed(p):
			state_machine.change_state("CrouchBack")
		else:
			state_machine.change_state("Idle")
