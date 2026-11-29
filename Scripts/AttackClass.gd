extends RefCounted
class_name AttackClass

enum AttackType {
	HIGH,			# Hits/blocks when enemy is standing, but is evaded when crouched/ducked
	MID,			# Is blockable both with stand-block & crouch-block
	LOW,			# Hits when enemy is stand-blocking
	OVERHEAD,		# Hits when enemy is crouch-blocking
	UNBLOCKABLE,	# Like Tekken unblockables, all you can do is interrupt the startup or evade
	GRAB, 			# Can't block, but can be evaded, interrupted, or grab breaked
}
enum HitEffectType {
	NORMAL,			# Standard grounded hitstun (jabs, mids, basic projectiles)
	LAUNCH,			# Launches opponent upward into juggle state (DP, launcher normals)
	KNOCKDOWN,		# Trips or knocks straight onto the floor (sweeps, throws)
	SLAM,			# Forces airborne opponent straight down into hard knockdown
	GROUND_BOUNCE,	# Slams down and rebounds upward for juggle combos
	WALL_BOUNCE,	# Fires horizontally into corner and rebounds for combos
	STAGGER,		# Extended grounded crumple/reel state for big punishes
	SPIN_OUT,		# Horizontal spinning knockback (Tatsumaki / hurricane kicks)
}
var attack_type : AttackType
var hit_effect_type : HitEffectType

var damage : float
var knockback : Vector2
var attack_pos : Vector2
var hitstun_frames : int
var blockstun_frames : int
