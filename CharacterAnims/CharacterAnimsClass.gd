extends Node2D
## I've made it so that the animations of the character
## is its own scene different from the base character scene itself.
## Just so that I don't have to stare at a cluttered ass scene tree
## And for convenience
class_name CharacterAnim

## Signal that gets emitted when an animation is done playing.
## For stuff that plays and then you go back to idle, like
## dashing, attacking, etc.
signal AnimationDone

@onready var p : Character = get_parent()

@export var hitboxes : Dictionary[StringName, HitboxComponent]

func setup_hitboxes() -> void:
	await get_tree().process_frame
	for hitbox in hitboxes.values(): if hitbox is HitboxComponent:
		hitbox.collision_layer_setup(p.is_p1)
	
	for hitbox_key in hitboxes.keys():
		hitboxes[hitbox_key].load_data_from_resource(p.attacks_moveset[hitbox_key])

func emit_anim_done() -> void:
	AnimationDone.emit()

func idle() -> void:
	assert(false, "Override this function")

func walk_forward() -> void:
	assert(false, "Override this function")

func walk_backward() -> void:
	assert(false, "Override this function")

func jump() -> void:
	assert(false, "Override this function")

func fall() -> void:
	assert(false, "Override this function")

func forward_dash() -> void:
	assert(false, "Override this function")

func back_dash() -> void:
	assert(false, "Override this function")

func standing_light() -> void:
	assert(false, "Override this function")

func standing_medium() -> void:
	assert(false, "Override this function")

func standing_heavy() -> void:
	assert(false, "Override this function")

func qcf_light() -> void:
	assert(false, "Override this function")

func qcf_medium() -> void:
	assert(false, "Override this function")

func qcf_heavy() -> void:
	assert(false, "Override this function")

func dp_light() -> void:
	assert(false, "Override this function")

func dp_medium() -> void:
	assert(false, "Override this function")

func dp_heavy() -> void:
	assert(false, "Override this function")

func play_normal_hurt() -> void:
	assert(false, "Override this function")

func play_knockdown_hurt() -> void:
	assert(false, "Override this function")

func play_sprint_forward() -> void:
	assert(false, "Override this function")

func play_block() -> void:
	assert(false, "Override this function")

func play_crouch() -> void:
	assert(false, "Override this function")

func play_crouch_forward() -> void:
	assert(false, "Override this function")

func play_crouch_back() -> void:
	assert(false, "Override this function")

func show_specific_sprite(sprite_name: String) -> void:
	assert(false, "Override this function")
