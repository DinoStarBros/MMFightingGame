extends State

var hitstun : float = 0
var knockback : Vector2

func enter(extra_data: Dictionary = {}) -> void:
	hitstun = extra_data["attack"].blockstun_frames
	knockback = extra_data["attack"].knockback
	
	p.velocity.x = (-knockback.x * 0.1) * p.current_side_facing 
	p.character_anim.play_block()
	p.generic_character_sfx.play_block1()

func physics_update(delta: float) -> void:
	frames_elapsed += 1
	p.velocity.y *= 0.7
	
	p.apply_friction(0.9)
	if frames_elapsed >= hitstun:
		state_machine.change_state("Idle")
