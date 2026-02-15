class_name ReturnMultipleValues

class TestObject:
	var number: int

static var _error_counter_1 := 0
static var _error_counter_2 := 0
static var _error_counter_3 := 0

static func pass_to_with_error() -> void:
	var obj := TestObject.new()
	var result := _do_thing_to(obj)
	if result != OK:
		_error_counter_1 += 1

static func _do_thing_to(obj: TestObject) -> Error:
	obj.number = Time.get_ticks_usec()
	if obj.number % 10 == 0:
		return ERR_INVALID_DATA
	return OK

static func return_array() -> void:
	var result := _do_return_values_array()
	if result[1] != OK:
		_error_counter_2 += 1

static func return_dict() -> void:
	var result := _do_return_values_dict()
	if result["error"] != OK:
		_error_counter_3 += 1

static func _do_return_values_array() -> Array:
	var obj := TestObject.new()
	obj.number = Time.get_ticks_usec()
	
	var error := OK
	if obj.number % 10 == 0:
		error = ERR_INVALID_DATA
	return [obj, error]
	
static func _do_return_values_dict() -> Dictionary:
	var obj := TestObject.new()
	obj.number = Time.get_ticks_usec()
	
	var error := OK
	if obj.number % 10 == 0:
		error = ERR_INVALID_DATA
	return {"obj" = obj, "error" = error}
