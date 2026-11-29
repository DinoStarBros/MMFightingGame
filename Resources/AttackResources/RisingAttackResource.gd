extends BaseAttackResource
class_name RisingAttackResource

## X is forward drift, Y is upward impulse.
@export var launch_velocity : Vector2 = Vector2(500, 2000)
## Punishable frames from landing after doing a rising attack.
@export var landing_recovery_frames : int = 10
## Cut horizontal velocity at the apex of rising attack.
@export var cut_vel_at_apex : bool = true
## The frames you spend going up after launching. After the frames are done, you go back down.
@export var launch_frames : int = 10

@export var launch_up_knockback: float = 1000
