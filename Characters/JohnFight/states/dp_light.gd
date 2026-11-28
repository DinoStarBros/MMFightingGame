extends BaseAttackState

func enter(extra_data: Dictionary = {}) -> void:
	p.character_anim.dp_light()

func physics_update(delta: float) -> void:
	p.apply_friction()
	frames_elapsed += 1
	
	if frames_elapsed >= attack_resource.startup_frames_time:
		p.velocity.y = -2000
		p.velocity.x = p.current_side_facing * 500
	
	if frames_elapsed >= attack_resource.total_frames:
		if p.is_on_floor():
			state_machine.change_state("Idle")
		else:
			state_machine.change_state("Fall")

func exit() -> void:
	p.velocity.y *= 0.5
