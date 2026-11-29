extends State

var hitstun : float = 0
var knockback : Vector2

func enter(extra_data: Dictionary = {}) -> void:
	hitstun = extra_data["attack"].hitstun_frames
	knockback = extra_data["attack"].knockback
	
	p.velocity.x = -knockback.x * p.current_side_facing
	p.velocity.y = -knockback.y
	p.character_anim.play_hurt()
	p.generic_character_sfx.play_hurt1()

func physics_update(delta: float) -> void:
	frames_elapsed += 1
	p.velocity.y *= 0.7
	
	p.apply_friction(0.9)
	if frames_elapsed >= hitstun:
		state_machine.change_state("Idle")
