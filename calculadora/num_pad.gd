extends GridContainer

var num : String = ""
var num2 : String = ""

var current_num : int = 1

var current_op : int
#0 = add /1 = sub /2 = div/3 = multi

var history : Array

var num_display : Label

func _ready() -> void:
	num_display = $"../Numero"

func _process(delta: float) -> void:
	match current_num:
		1:
			num_display.text = num
		2:
			num_display.text = num2

func check_op():
	match current_num:
		1:
			if num == "":
				return false
		2:
			if num2 == "":
				return false
	
	return true


func history_array(numero: String, operacao: int):
	var hist_array : Array = [numero, operacao]
	history.push_front(hist_array)
	print(history)


func finish_operation():
	var result : int
	match current_op:
		0:
			result = num.to_float() + num2.to_float()
		1:
			result = num.to_float() - num2.to_float()
		2:
			result = num.to_float() / num2.to_float()
		3:
			result = num.to_float() * num2.to_float()
	
	history_array(num2, current_op)
	num = str(result)
	num2 = ""
	current_num = 1
	
	return result

func _on_pressed(source: Button) -> void:
	var new_num : String = source.text
	match current_num:
		1:
			if num == "":
				num = new_num
				print(num)
			elif num.length() < 9:
				num += new_num
				print(num)
		2:
			if num2 == "":
				num2 = new_num
				print(num2)
			elif num2.length() < 9:
				num2 += new_num
				print(num2)

func _on_addition_pressed() -> void:
	if num2.is_empty():
		current_num = 2
	current_op = 0

func _on_sub_pressed() -> void:
	if num2.is_empty():
		current_num = 2
	current_op = 1

func _on_division_pressed() -> void:
	if num2.is_empty():
		current_num = 2
	current_op = 2

func _on_multiplication_pressed() -> void:
	if num2.is_empty():
		current_num = 2
	current_op = 3

func _on_undo_pressed() -> void:
	if history.is_empty():
		match current_num:
			1:
				num = ""
			2:
				num2 = ""
	else:
		var hist = history.front()
		undo_operation(hist[0], hist[1])

func undo_operation(number: String, operation: int):
	var result : int
	current_op = operation
	match current_op:
		0:
			result = num.to_float() - number.to_float()
		1:
			result = num.to_float() + number.to_float()
		2:
			result = num.to_float() * number.to_float()
		3:
			result = num.to_float() / number.to_float()
	
	history.pop_front()
	print(history)
	
	num = str(result)
	num2 = ""
	current_num = 1
	
	return result



func _on_enter_pressed() -> void:
	if num != "" && num2 != "":
		finish_operation()
