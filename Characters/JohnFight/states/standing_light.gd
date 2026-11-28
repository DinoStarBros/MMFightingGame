extends BaseAttackState

func _ready() -> void:
	attack_resource = p.attacks_moveset["StandingL"]

func enter(extra_data: Dictionary = {}) -> void:
	p.character_anim.standing_light()

func physics_update(delta: float) -> void:
	p.apply_friction()
	
	frames_elapsed += 1
	
	#if frames_elapsed >= p.attacks_moveset["StandingL"].recovery_start_frame:
	if frames_elapsed >= attack_resource.recovery_start_frame:
		if what_was_just_pressed() == Command.CommandTypes.TWO:
			state_machine.change_state("StandingM")
		elif what_was_just_pressed() == Command.CommandTypes.THREE:
			state_machine.change_state("StandingH")
	
	#if frames_elapsed >= p.attacks_moveset["StandingL"].total_frames:
	if frames_elapsed >= attack_resource.total_frames:
		state_machine.change_state("Idle")

func exit() -> void:
	pass
