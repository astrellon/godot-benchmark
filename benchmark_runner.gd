extends Node2D

@export var label: Label

func _ready() -> void:
	JSONTests.init()
	_run_tests()

func _run_tests() -> void:
	const times = 1000
	_run_test("Pass and return error", ReturnMultipleValues.pass_to_with_error, times)
	_run_test("Return array", ReturnMultipleValues.return_array, times)
	_run_test("Return dict", ReturnMultipleValues.return_dict, times)

@warning_ignore("shadowed_variable_base_class")
func _run_test(name: String, test: Callable, times: int) -> void:
	var before_time := Time.get_ticks_usec()
	for i in range(times):
		test.call()

	var after_time := Time.get_ticks_usec()
	var total_time := after_time - before_time
	var average_time := float(total_time) / float(times)

	self.label.text += "\n%s: total_time: %sms for %s iterations, average time: %sus" % [name, total_time, times, average_time]
