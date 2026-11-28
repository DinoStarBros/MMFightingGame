extends ProjectileAttackState

func enter(extra_data: Dictionary = {}) -> void:
	frames_elapsed = 0
	
	p.character_anim.qcf_medium()
	projectile_attack_resource = p.attacks_moveset["QCFM"]

func physics_update(delta: float) -> void:
	p.apply_friction()
	frames_elapsed += 1
	
	if frames_elapsed >= projectile_attack_resource.projectile_spawn_frame and !projectile_spawned:
		p.spawn_bullet(projectile_attack_resource)
		projectile_spawned = true
	
	if frames_elapsed >= projectile_attack_resource.total_frames:
		state_machine.change_state("Idle")

func exit() -> void:
	pass
