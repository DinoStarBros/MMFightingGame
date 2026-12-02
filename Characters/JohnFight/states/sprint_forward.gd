extends State

func enter(extra_data: Dictionary = {}) -> void:
	frames_elapsed = 0
	
	p.velocity.x = (p.forward_dash_speed * 0.7) * p.current_side_facing
	p.character_anim.play_sprint_forward()

func physics_update(delta: float) -> void:
	if !DirectionInput.forward_pressed(p):
		state_machine.change_state("Idle")
	
	if DirectionInput.up_forward_pressed(p) and p.can_dash_jump:
		state_machine.change_state("DashJumpForward")
	p.grounded_attacks_handle()
