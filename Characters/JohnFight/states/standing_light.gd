extends BaseAttackState

func enter(extra_data: Dictionary = {}) -> void:
	p.character_anim.standing_light()

func update(delta: float) -> void:
	buffered_input = what_was_just_pressed()

func physics_update(delta: float) -> void:
	p.apply_friction()
	frames_elapsed += 1
	
	if frames_elapsed >= attack_resource.recovery_start_frame:
		if buffered_input == Command.CommandTypes.TWO:
			state_machine.change_state("StandingM")
		if buffered_input == Command.CommandTypes.THREE:
			state_machine.change_state("StandingH")
	
	if frames_elapsed >= attack_resource.total_frames:
		state_machine.change_state("Idle")
