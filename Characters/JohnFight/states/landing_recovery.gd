extends State

var extra_landing_recovery_frames : int = 0

func enter(extra_data: Dictionary = {}) -> void:
	extra_landing_recovery_frames = extra_data.get("extra_landing_recovery_frames", 0)

func physics_update(delta: float) -> void:
	frames_elapsed += 1
	p.apply_friction(0.5)
	
	if frames_elapsed >= p.landing_recovery_frames + extra_landing_recovery_frames:
		state_machine.change_state("Idle")
