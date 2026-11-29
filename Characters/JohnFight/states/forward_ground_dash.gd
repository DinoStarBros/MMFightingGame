extends State

func enter(extra_data: Dictionary = {}) -> void:
	p.velocity.x = p.forward_dash_speed * p.current_side_facing
	p.character_anim.forward_dash()

func physics_update(delta: float) -> void:
	
	p.velocity.x *= p.f_dash_friction
	
	frames_elapsed += 1
	if frames_elapsed >= p.f_dash_total_frames:
		state_machine.change_state("Idle")
	
	if frames_elapsed >= (p.f_dash_total_frames * 0.5) and p.can_sprint:
		if DirectionInput.forward_pressed(p):
			state_machine.change_state("SprintForward")
	
	if DirectionInput.up_forward_pressed(p) and p.can_dash_jump:
		state_machine.change_state("DashJumpForward")
