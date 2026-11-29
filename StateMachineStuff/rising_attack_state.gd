extends BaseAttackState
class_name RisingAttackState

var rising_attack_resource: RisingAttackResource

func initialize_attack_resource() -> void:
	rising_attack_resource = p.attacks_moveset.get(name)
	assert(rising_attack_resource != null, "Key in p.attacks_moveset probably doesn't match State Node name: " + str(name))
