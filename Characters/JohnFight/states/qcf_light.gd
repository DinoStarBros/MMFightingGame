extends ProjectileAttackState


func enter(extra_data: Dictionary = {}) -> void:
	frames_elapsed = 0
	
	p.character_anim.qcf_light()
	projectile_attack_resource = p.attacks_moveset["QCFL"]

func physics_update(delta: float) -> void:
	p.apply_friction()
	frames_elapsed += 1
	
	#if frames_elapsed >= p.qcf_l_startup and !bullet_spawned:
	if frames_elapsed >= projectile_attack_resource.projectile_spawn_frame and !projectile_spawned:
		p.spawn_bullet(projectile_attack_resource)
		projectile_spawned = true
	
	#if frames_elapsed >= p.attacks_moveset["QCFL"].total_frames:
	if frames_elapsed >= projectile_attack_resource.total_frames:
		state_machine.change_state("Idle")

func exit() -> void:
	pass
