extends RisingAttackState

func enter(extra_data: Dictionary = {}) -> void:
	p.character_anim.dp_medium()
	p.generic_character_sfx.play_dp_rise()

func physics_update(delta: float) -> void:
	p.apply_friction()
	frames_elapsed += 1
	
	if frames_elapsed >= rising_attack_resource.startup_frames_time:
		p.velocity.y = -rising_attack_resource.launch_velocity.y
		p.velocity.x = p.current_side_facing * rising_attack_resource.launch_velocity.x
	
	if frames_elapsed >= rising_attack_resource.launch_frames + rising_attack_resource.startup_frames_time:
		if p.is_on_floor():
			state_machine.change_state("Idle")
		else:
			state_machine.change_state("Fall", {"extra_landing_recovery_frames": rising_attack_resource.landing_recovery_frames})

func exit() -> void:
	if rising_attack_resource.cut_vel_at_apex:
		p.velocity.y *= 0.2
