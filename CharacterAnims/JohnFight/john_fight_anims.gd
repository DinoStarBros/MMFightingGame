extends CharacterAnim
class_name JohnFightAnims

@onready var anim: AnimationPlayer = %anim
@onready var sprites_parent: Node2D = %sprites

func _ready() -> void:
	setup_hitboxes()

func idle() -> void:
	play_animation("idle")

func walk_forward() -> void:
	play_animation("walk_forward")

func walk_backward() -> void:
	play_animation("walk_backward")

func jump() -> void:
	play_animation("jump")
	play_sfx_pitch_rand(%jump)

func fall() -> void:
	play_animation("fall")

func forward_dash() -> void:
	play_animation("forward_dash")
	play_sfx_pitch_rand(%dash)

func back_dash() -> void:
	play_animation("back_dash")
	play_sfx_pitch_rand(%dash, 0.8)

func standing_light() -> void:
	
	play_animation("standing_light")
	play_sfx_pitch_rand(%atk)

func standing_medium() -> void:
	play_animation("standing_medium")
	play_sfx_pitch_rand(%atk, 0.8)

func standing_heavy() -> void:
	play_animation("standing_heavy")
	play_sfx_pitch_rand(%heavy_atk_wind, 1.2)

func qcf_light() -> void:
	play_animation("qcf_light")

func qcf_medium() -> void:
	play_animation("qcf_medium")

func qcf_heavy() -> void:
	play_animation("qcf_heavy")

func dp_light() -> void:
	play_animation("dp_light")

func dp_medium() -> void:
	play_animation("dp_medium")

func dp_heavy() -> void:
	play_animation("dp_heavy")

func play_normal_hurt() -> void:
	call_deferred("play_animation", "normal_hurt")

func play_knockdown_hurt() -> void:
	call_deferred("play_animation", "knockdown_hurt")

func play_sprint_forward() -> void:
	play_animation("sprint_forward")

func play_block() -> void:
	play_animation("block")

func play_crouch() -> void:
	play_animation("crouch")

func play_crouch_forward() -> void:
	play_animation("crouch_forward")

func play_crouch_back() -> void:
	play_animation("crouch_back")

func play_animation(animation_name : StringName):
	anim.stop()
	anim.play(animation_name)
	show_specific_sprite(animation_name)

func show_specific_sprite(sprite_name: String) -> void:
	for s in sprites_parent.get_children():
		s.hide()
	
	find_child(sprite_name).show()

func play_sfx_pitch_rand(sfx: AudioStreamPlayer,base_pitch: float = 1, pitch_deviation: float = .1, start_pos:float=0) -> void:
	sfx.pitch_scale = base_pitch + randf_range(-pitch_deviation, pitch_deviation)
	sfx.play(start_pos)
