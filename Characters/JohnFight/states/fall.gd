extends State

var landing_recovery_frames : int = 0

func enter(extra_data: Dictionary = {}) -> void:
	p.character_anim.fall()
	
	frames_elapsed = 0
	
	#print(p.global_position.y)
	# The peak is fucking 283.whatever bullshit decimals follow
	# 283.590545654297
	landing_recovery_frames = extra_data.get("extra_landing_recovery_frames", 0)

func physics_update(delta: float) -> void:
	frames_elapsed += 1
	
	if p.is_on_floor():
		state_machine.change_state("LandingRecovery", {"extra_landing_recovery_frames": landing_recovery_frames})
