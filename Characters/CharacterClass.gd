extends CharacterBody2D
class_name Character

enum CharacterP1orP2 {
	P1, P2
}

## 1 = Character is currently on the Left, facing right :::
## -1 = Character is currently on the Right, facing left
## : Basically, the number is just what way the character
## should be facing
var current_side_facing : int = 1:
	set(value):
		current_side_facing = value
		#character_anim.scale.x *= current_side_facing
		flip_sprite_anims(current_side_facing)
var is_p1 : bool

func _ready() -> void:
	is_p1 = character_p1_or_p2 == CharacterP1orP2.P1
	
	match character_p1_or_p2:
		CharacterP1orP2.P1:
			current_side_facing = 1
			References.player_1_character = self
		CharacterP1orP2.P2:
			current_side_facing = -1
			References.player_2_character = self
	
	_onready()

func _onready() -> void:
	pass

func flip_sprite_anims(side: int) -> void:
	if side == 1:
		# Switched to facing right
		if character_anim.scale.x >= 0:
			character_anim.scale.x *= 1
		elif character_anim.scale.x <= 0:
			character_anim.scale.x *= -1
	else:
		# Switched to facing left
		if character_anim.scale.x >= 0:
			character_anim.scale.x *= -1
		elif character_anim.scale.x <= 0:
			character_anim.scale.x *= 1

func face_enemy() -> void:
	if !References.player_1_character:
		return
	
	var both_players_on_floor : bool = (
		References.player_1_character.is_on_floor() and
		References.player_2_character.is_on_floor()
	)
	
	# You should only be able to autoface once both characters are on the floor
	# So that you can do crossups & cool stuff like that
	if !both_players_on_floor:
		return
	
	if is_p1:
		if global_position.x < References.player_2_character.global_position.x:
			current_side_facing = 1
		else:
			current_side_facing = -1
	else:
		if global_position.x < References.player_1_character.global_position.x:
			current_side_facing = 1
		else:
			current_side_facing = -1

var dir_history : Array
var atk_history : Array
var input_limit : int
var frames_since_last_dir_input : int
var frames_since_last_atk_input : int
var dir_frames_length_history : Array
var atk_frames_length_history : Array

var gatling_count : int

@export var attacks_moveset : Dictionary[StringName, BaseAttackResource]

@export var character_p1_or_p2 : CharacterP1orP2
@export var input_reader : InputReader
@export var character_anim : CharacterAnim
@export var state_machine : StateMachine
@export var generic_character_sfx : GenericCharacterSFX

@export_category("Movement Stats")
@export var forward_move_speed : float = 500
@export var backward_move_speed : float = 300
@export var jump_speed: float = 700
@export_subgroup("Dash Stats")
@export var forward_dash_speed : float = 1000
@export var f_dash_friction : float = 0.9
@export var backward_dash_speed : float = 800
@export var b_dash_friction : float = 0.9

@export_category("Frame Data BS")
@export_subgroup("Jump Frame Data")
@export var jump_startup_frames : int = 3
@export var landing_recovery_frames : int = 1
@export_subgroup("Dash Frames")
@export var f_dash_total_frames : int = 19
@export var b_dash_total_frames : int = 23

@export_subgroup("DP Specials")
@export var dp_l_startup : int = 5
@export var dp_l_frame_total : int = 14

@export_category("Damage Stats")
@export var qcf_l_dmg : float = 700
@export var projectile_x_speed : float = 2000

## The light medium heavy attacks
func lmh_attacks_handle() -> void:
	if AttackInput.attack_just_pressed(self, Command.CommandTypes.ONE):
		state_machine.change_state("StandingL")
		#state_machine.change_state("LMHStandingAttacks", {"button_pressed": Command.CommandTypes.ONE})
	if AttackInput.attack_just_pressed(self, Command.CommandTypes.TWO):
		state_machine.change_state("StandingM")
		#state_machine.change_state("LMHStandingAttacks", {"button_pressed": Command.CommandTypes.TWO})
	if AttackInput.attack_just_pressed(self, Command.CommandTypes.THREE):
		state_machine.change_state("StandingH")
		#state_machine.change_state("LMHStandingAttacks", {"button_pressed": Command.CommandTypes.THREE})

## Special Moves with the QCF
func qcf_specials_handle() -> void:
	if AttackInput.attack_just_pressed(self, Command.CommandTypes.ONE):
		state_machine.change_state("QCFL")
	if AttackInput.attack_just_pressed(self, Command.CommandTypes.TWO):
		state_machine.change_state("QCFM")
	if AttackInput.attack_just_pressed(self, Command.CommandTypes.THREE):
		state_machine.change_state("QCFH")

## Special Moves with the DP input
func dp_specials_handle() -> void:
	if AttackInput.attack_just_pressed(self, Command.CommandTypes.ONE):
		state_machine.change_state("DPL")

## All grounded attacks/actions, like LMH attacks, Fireball, DP, etc.
func grounded_attacks_handle() -> void:
	
	if MotionInput.dragon_punch_forward(self):
		
		dp_specials_handle()
		
	elif MotionInput.quarter_circle_forward(self):
		
		qcf_specials_handle()
		
	else:
		lmh_attacks_handle()
		
		easy_button_specials()

func easy_button_specials() -> void:
	if DirectionInput.is_input_down(self, input_reader.current_dir):
		if (
			AttackInput.attack_just_pressed(self, Command.CommandTypes.ONE_FOUR)
			or
			AttackInput.attack_just_pressed(self, Command.CommandTypes.FOUR)
		):
			state_machine.change_state("DPL")
		elif AttackInput.attack_just_pressed(self, Command.CommandTypes.TWO_FOUR):
			state_machine.change_state("DPM")
		elif AttackInput.attack_just_pressed(self, Command.CommandTypes.THREE_FOUR):
			state_machine.change_state("DPH")
	else:
		if (
		AttackInput.attack_just_pressed(self, Command.CommandTypes.ONE_FOUR)
		or
		AttackInput.attack_just_pressed(self, Command.CommandTypes.FOUR)
		):
			state_machine.change_state("QCFL")
			
		elif AttackInput.attack_just_pressed(self, Command.CommandTypes.TWO_FOUR):
			state_machine.change_state("QCFM")
		elif AttackInput.attack_just_pressed(self, Command.CommandTypes.THREE_FOUR):
			state_machine.change_state("QCFH")

## For States where the character's supposed to stand still, like attacks
func apply_friction(friction:float = 0.7) -> void:
	velocity.x *= friction
