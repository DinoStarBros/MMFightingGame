extends Node2D
class_name Projectile

@export var hitbox : HitboxComponent

var velocity : Vector2
var lifetime: float

func _ready() -> void:
	pass

func move(delta: float) -> void:
	global_position += velocity * delta
	lifetime -= delta
	if lifetime <= 0:
		queue_free()

func _on_hit(attack: AttackClass) -> void:
	queue_free()
