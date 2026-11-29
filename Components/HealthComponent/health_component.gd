extends Node2D
class_name HealthComponent

@export var health_bar : FancyHealthbar
@export var p : Character

@export var max_hp : int = 10000
var hp : int:
	set(value):
		hp = value

func _ready() -> void:
	hp = max_hp

func calculate_damage(attack: AttackClass) -> void:
	if p.is_blocking:
		pass
	else:
		hp -= roundi(attack.damage)

func _physics_process(delta: float) -> void:
	if health_bar:
		health_bar.max_value = max_hp
		health_bar.value = hp
		if owner.is_p1:
			health_bar.the_name = "Player 1"
		else:
			health_bar.the_name = "Player 2"
