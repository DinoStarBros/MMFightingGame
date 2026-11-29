extends State
class_name BaseAttackState

var _what_was_pressed : Command.CommandTypes
var attack_resource : BaseAttackResource

var buffered_input : Command.CommandTypes

func initialize_attack_resource() -> void:
	attack_resource = p.attacks_moveset[name]
	assert(attack_resource != null, "Key in p.attacks_moveset probably doesn't match State Node name: " + str(name))

# Call this in update()
func what_was_just_pressed(restart_buffer_input: bool = false) -> Command.CommandTypes:
	if restart_buffer_input:
		_what_was_pressed = Command.CommandTypes.NEUTRAL
	
	if p.input_reader.just_atk_pressed(Command.CommandTypes.TWO):
		_what_was_pressed = Command.CommandTypes.TWO
	elif p.input_reader.just_atk_pressed(Command.CommandTypes.THREE):
		_what_was_pressed = Command.CommandTypes.THREE
	
	return _what_was_pressed
