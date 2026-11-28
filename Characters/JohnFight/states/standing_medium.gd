extends BaseAttackState

func enter(extra_data: Dictionary = {}) -> void:
	frames_elapsed = 0
	
	p.character_anim.standing_medium()

func update(delta: float) -> void:
	pass

func physics_update(delta: float) -> void:
	p.apply_friction()
	frames_elapsed += 1
	
	if frames_elapsed >= p.attacks_moveset["StandingM"].recovery_start_frame:
		if what_was_just_pressed() == Command.CommandTypes.THREE:
			state_machine.change_state("StandingHeavy")
	
	if frames_elapsed >= p.attacks_moveset["StandingM"].total_frames:
		state_machine.change_state("Idle")

func exit() -> void:
	pass
