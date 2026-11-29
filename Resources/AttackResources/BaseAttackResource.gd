extends Resource
class_name BaseAttackResource

@export var damage: float = 300
@export var knockback: Vector2 = Vector2(100, 0)
@export var stun_frames_on_hit: int = 11
@export var stun_frames_on_block: int = 6
## This is how many frames till u can start buffering/cancels
@export var recovery_start_frame: int = 7

@export var total_frames: int = 13
## In the case of projectile attacks, how many frames it'll take for the projectile to spawn.
## IN the case of rising attacks, it's the frame that character rises/jumps up.
@export var startup_frames_time: int = 4

@export_category("Attack & Hit effect categorization")
@export var attack_type : AttackClass.AttackType
@export var hit_effect_type : AttackClass.HitEffectType

@export_category("Cancel/Gatling stuff")
@export var cancel_routes : Dictionary[Command.CommandTypes, StringName]
