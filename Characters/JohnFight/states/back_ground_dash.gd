extends State

func enter(extra_data: Dictionary = {}) -> void:
	frames_elapsed = 0
	
	p.velocity.x = -p.backward_dash_speed * p.current_side_facing
	p.character_anim.back_dash()

func physics_update(delta: float) -> void:
	
	p.velocity.x *= p.b_dash_friction
	
	frames_elapsed += 1
	if frames_elapsed >= p.b_dash_total_frames:
		state_machine.change_state("Idle")
	
	if DirectionInput.up_backward_pressed(p) and p.can_dash_jump:
		state_machine.change_state("DashJumpBack")
