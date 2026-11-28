extends BaseAttackState

func enter(extra_data: Dictionary = {}) -> void:
	frames_elapsed = 0
	
	p.character_anim.standing_heavy()

func physics_update(delta: float) -> void:
	
	p.apply_friction()
	frames_elapsed += 1
	
	if frames_elapsed >= p.attacks_moveset["StandingH"].total_frames:
		state_machine.change_state("Idle")

func exit() -> void:
	pass
