extends BaseAttackState
class_name ProjectileAttackState

var projectile_attack_resource: ProjectileAttackResource
var projectile_spawned : bool = false

func initialize_attack_resource() -> void:
	projectile_attack_resource = p.attacks_moveset.get(name)
	assert(projectile_attack_resource != null, "Key in p.attacks_moveset probably doesn't match State Node name: " + str(name))
