extends Node2D

@export var label: Label

var packed_bytes := PackedByteArray()
var packed_int := PackedInt64Array()

func _ready() -> void:
	packed_bytes.resize(1024 * 8)
	packed_int.resize(1024)
	
	for i in range(1024):
		packed_bytes.encode_s64(i * 8, i)
		packed_int.append(i)
	
	_run_tests()

func _run_tests() -> void:
	const times = 1000
	_run_test("Test NOP", _test_nop, times)
	_run_test("Test Get Byte", _test_get_encode, times)
	_run_test("Test Get Int", _test_get_ints, times)

@warning_ignore("shadowed_variable_base_class")
func _run_test(name: String, test: Callable, times: int) -> void:
	var before_time := Time.get_ticks_usec()
	for i in range(times):
		test.call()

	var after_time := Time.get_ticks_usec()
	var total_time := after_time - before_time
	var average_time := float(total_time) / float(times)

	self.label.text += "\n%s: total_time: %sms, average time: %sms" % [name, total_time, average_time]
	
func _test_nop() -> void:
	pass

func _test_get_encode() -> void:
	for i in range(1024):
		var t = i * 8
		var a = packed_bytes.decode_s8(t)
		var b = packed_bytes.decode_s8(t + 1)
		var c = packed_bytes.decode_s8(t + 2)
		var d = packed_bytes.decode_s8(t + 3)
		#var e = packed_bytes.decode_s8(t + 4)
		#var f = packed_bytes.decode_s8(t + 5)
		#var g = packed_bytes.decode_s8(t + 6)
		#var h = packed_bytes.decode_s8(t + 7)

func _test_get_ints() -> void:
	for i in range(1024):
		var t = packed_int.get(i)
		var a = t & 0xFF
		var b = (t >> 8) & 0xFF
		var c = (t >> 16) & 0xFF
		var d = (t >> 24) & 0xFF
		#var e = (t >> 32) & 0xFF
		#var f = (t >> 40) & 0xFF
		#var g = (t >> 48) & 0xFF
		#var h = (t >> 56) & 0xFF

static func get_type1(type: int) -> int:
	return type & 0xFF

static func get_type2(type: int) -> int:
	return (type >> 8) & 0xFF

static func get_type3(type: int) -> int:
	return (type >> 16) & 0xFF

static func get_type4(type: int) -> int:
	return (type >> 24) & 0xFF

static func get_types(type: int) -> Vector4i:
	var a = type & 0xFF
	var b = (type >> 8) & 0xFF
	var c = (type >> 16) & 0xFF
	var d = (type >> 24) & 0xFF
	return Vector4i(a, b, c, d)
	
#static func get_type5(type: int) -> int:
	#return (type >> 32) & 0xFF
#
#static func get_type6(type: int) -> int:
	#return (type >> 40) & 0xFF
