extends BaseAttackResource
## For attacks that have projectiles attached to them.
## Most commonly QCF Hadouken typa stuff.
class_name ProjectileAttackResource

@export var projectile_speed : float = 2000
## The frame which the projectile spawns
@export var projectile_spawn_frame : int = 15
## In seconds
@export var projectile_lifetime: float = 10.0
