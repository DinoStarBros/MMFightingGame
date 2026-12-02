extends State

func enter(extra_data: Dictionary = {}) -> void:
	p.character_anim.play_crouch_forward()

func physics_update(delta: float) -> void:
	if !DirectionInput.down_forward_pressed(p):
		if DirectionInput.is_input_down(p, p.input_reader.current_dir):
			state_machine.change_state("Crouch")
		elif DirectionInput.down_backward_pressed(p):
			state_machine.change_state("CrouchForward")
		else:
			state_machine.change_state("Idle")
