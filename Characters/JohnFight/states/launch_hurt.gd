extends State

var hitstun : float = 0
var knockback : float = 0
var launch_up_knockback : float = 0

func enter(extra_data: Dictionary = {}) -> void:
	hitstun = extra_data["hitstun"]
	knockback = extra_data["knockback"]
	
	p.velocity.x = -knockback * p.current_side_facing
	p.velocity.y = launch_up_knockback
	p.character_anim.play_hurt()
	p.generic_character_sfx.play_hurt1()

func physics_update(delta: float) -> void:
	frames_elapsed += 1
	p.velocity.y *= 0.7
	
	p.apply_friction(0.9)
	if frames_elapsed >= hitstun:
		if p.is_on_floor():
			state_machine.change_state("Idle")
		else:
			state_machine.change_state("Fall")
