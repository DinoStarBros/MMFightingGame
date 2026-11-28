extends BaseAttackState

func enter(extra_data: Dictionary = {}) -> void:
	p.character_anim.standing_heavy()

func physics_update(delta: float) -> void:
	p.apply_friction()
	frames_elapsed += 1
	
	if frames_elapsed >= attack_resource.total_frames:
		state_machine.change_state("Idle")
