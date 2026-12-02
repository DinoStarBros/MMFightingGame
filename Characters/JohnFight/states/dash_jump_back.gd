extends State

func enter(extra_data: Dictionary = {}) -> void:
	
	p.character_anim.jump()
	p.velocity.y = -p.jump_speed
	p.velocity.x = (-p.backward_dash_speed * 0.5) * p.current_side_facing

func physics_update(delta: float) -> void:
	
	if p.velocity.y > 0:
		state_machine.change_state("Fall")
