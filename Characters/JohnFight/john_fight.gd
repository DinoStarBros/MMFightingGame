extends Character
class_name JohnFight

@onready var hurtbox_component: HurtboxComponent = %HurtboxComponent

func _onready() -> void:
	hurtbox_component.collision_layer_setup(is_p1)
	hurtbox_component.Hurt.connect(hurt)

func _physics_process(delta: float) -> void:
	move_and_slide()
	
	dir_history = input_reader.dir_history
	atk_history = input_reader.atk_history
	input_limit = input_reader.input_limit
	frames_since_last_dir_input = input_reader.frames_since_last_dir_input
	frames_since_last_atk_input = input_reader.frames_since_last_atk_input
	dir_frames_length_history = input_reader.dir_frames_length_history
	atk_frames_length_history = input_reader.atk_frames_length_history
	
	if not is_on_floor():
		if velocity.y >= 0:
			# Falling
			velocity.y += Global.GRAVITY * delta * 3.4
		else:
			# Jumping
			velocity.y += Global.GRAVITY * delta * 2.9
	
	face_enemy()
	
	# 3
	# 22
	# 20
	# 1
	
	is_blocking = state_machine.current_state.name == "Back"

func hurt(attack: AttackClass) -> void:
	var state_to_change_to : StringName
	match attack.hit_effect_type:
		attack.HitEffectType.NORMAL:
			state_to_change_to = "NormalHurt"
		attack.HitEffectType.LAUNCH:
			state_to_change_to = "LaunchHurt"
		attack.HitEffectType.KNOCKDOWN:
			state_to_change_to = "KnockdownHurt"
		attack.HitEffectType.SLAM:
			state_to_change_to = "SlamHurt"
		attack.HitEffectType.GROUND_BOUNCE:
			state_to_change_to = "GroundBounceHurt"
		attack.HitEffectType.WALL_BOUNCE:
			state_to_change_to = "WallBounceHurt"
		attack.HitEffectType.STAGGER:
			state_to_change_to = "StaggerHurt"
		attack.HitEffectType.SPIN_OUT:
			state_to_change_to = "SpinOutHurt"
		_:
			state_to_change_to = "NormalHurt"
	
	if is_blocking:
		state_machine.change_state(
			"Block",
			{
				"attack": attack
			}
		)

	else:
		state_machine.change_state(
			state_to_change_to,
			{
				"attack": attack
			}
		)

func spawn_bullet(attack_resource : ProjectileAttackResource) -> void:
	var bullet : Projectile = References.bullet_scn.instantiate()
	if bullet.hitbox:
		bullet.hitbox.collision_layer_setup(is_p1)
		bullet.hitbox.load_data_from_resource(attack_resource)
	bullet.lifetime = attack_resource.projectile_lifetime
	References.stage.add_child(bullet)
	bullet.velocity.x = current_side_facing * attack_resource.projectile_speed
	bullet.global_position = global_position
