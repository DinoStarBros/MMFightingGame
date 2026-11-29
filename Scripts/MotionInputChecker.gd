extends DirectionInput
## For motion inputs SPECIFICALLY
## like Quarter Circle Forwards, DPs, etc.
## So that the DirectionInputScript wont be bloated as helll
class_name MotionInput

## Forward, Down, Down-Forward
static func dragon_punch_forward(p: Character) -> bool:
	if p.dir_history.size() == 0:
		return false
	
	if not(p.frames_since_last_dir_input <= MOTION_INPUT_BUFFER_WINDOW):
		return false
	
	var n_f_n_d_df : Array[bool] = [
		down_forward_pressed(p),
		is_input_down(p, p.dir_history[p.input_limit - 3]),
		is_input_neutral(p, p.dir_history[p.input_limit - 4]),
		is_input_forward(p, p.dir_history[p.input_limit - 5]),
		is_input_neutral(p, p.dir_history[p.input_limit - 6]),
	]
	
	var n_f_n_d_df_n : Array[bool] = [
		neutral_pressed(p),
		is_input_down_forward(p, p.dir_history[p.input_limit - 3]),
		is_input_down(p, p.dir_history[p.input_limit - 4]),
		is_input_neutral(p, p.dir_history[p.input_limit - 5]),
		is_input_forward(p, p.dir_history[p.input_limit - 6]),
		is_input_neutral(p, p.dir_history[p.input_limit - 7]),
	]
	
	var n_f_n_d_df_f_n : Array[bool] = [
		neutral_pressed(p),
		is_input_forward(p, p.dir_history[p.input_limit - 3]),
		is_input_down_forward(p, p.dir_history[p.input_limit - 4]),
		is_input_down(p, p.dir_history[p.input_limit - 5]),
		is_input_neutral(p, p.dir_history[p.input_limit - 6]),
		is_input_forward(p, p.dir_history[p.input_limit - 7]),
		is_input_neutral(p, p.dir_history[p.input_limit - 8]),
	]
	
	var n_f_d_df_f_n : Array[bool] = [
		neutral_pressed(p),
		is_input_forward(p, p.dir_history[p.input_limit - 3]),
		is_input_down_forward(p, p.dir_history[p.input_limit - 4]),
		is_input_down(p, p.dir_history[p.input_limit - 5]),
		is_input_forward(p, p.dir_history[p.input_limit - 6]),
		is_input_neutral(p, p.dir_history[p.input_limit - 7]),
	]
	
	return (
		not false in n_f_n_d_df
		or
		not false in n_f_n_d_df_n
		or
		not false in n_f_n_d_df_f_n
		or 
		not false in n_f_d_df_f_n
		
	)


static func quarter_circle_forward(p: Character) -> bool:
	if p.dir_history.size() == 0:
		return false
	
	if not(p.frames_since_last_dir_input <= MOTION_INPUT_BUFFER_WINDOW):
		return false
	
	## At the end of QCF, Holding down forward
	var d_df_f : Array[bool] = [
		forward_pressed(p),
		is_input_down_forward(p, p.dir_history[p.input_limit - 3]),
		is_input_down(p, p.dir_history[p.input_limit - 4])
	]
	
	## At the end of QCF, Pressed forward then neutral
	var d_df_f_n : Array[bool] = [
		neutral_pressed(p),
		is_input_forward(p, p.dir_history[p.input_limit - 3]),
		is_input_down_forward(p, p.dir_history[p.input_limit - 4]),
		is_input_down(p, p.dir_history[p.input_limit - 5])
	]
	
	## Lenient QCF, pressed down->hold forward, no df
	var d_f : Array[bool] = [
		forward_pressed(p),
		is_input_down(p, p.dir_history[p.input_limit - 3])
	]
	
	## Lenient QCF, pressed down->neutral->hold forward, no df
	var d_n_f : Array[bool] = [
		forward_pressed(p),
		is_input_neutral(p, p.dir_history[p.input_limit - 3]),
		is_input_down(p, p.dir_history[p.input_limit - 4])
	]
	
	## Lenient QCF, pressed down->tap forward, no df
	var d_f_n : Array[bool] = [
		neutral_pressed(p),
		is_input_forward(p, p.dir_history[p.input_limit - 3]),
		is_input_down(p, p.dir_history[p.input_limit - 4]),
	]
	
	## Lenient QCF, pressed down->neutral->tap forward, no df
	var d_n_f_n : Array[bool] = [
		neutral_pressed(p),
		is_input_forward(p, p.dir_history[p.input_limit - 3]),
		is_input_neutral(p, p.dir_history[p.input_limit - 4]),
		is_input_down(p, p.dir_history[p.input_limit - 5])
	]
	
	# "not false in" basically means, check if there's no false elements in the array
	# check if all elements in array are true
	# which means all the inputs are in the correct order
	return (
	not false in d_df_f
	or
	not false in d_df_f_n
	or
	not false in d_f
	or
	not false in d_n_f
	or 
	not false in d_f_n
	or
	not false in d_n_f_n
	)
