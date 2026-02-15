class_name ArrayPackingTests

static var packed_bytes := PackedByteArray()
static var packed_int := PackedInt64Array()

static func init() -> void:
	packed_bytes.resize(1024 * 8)
	packed_int.resize(1024)
	
	for i in range(1024):
		packed_bytes.encode_s64(i * 8, i)
		packed_int.append(i)

static func test_nop() -> void:
	pass

static func test_get_encode() -> void:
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

static func test_get_ints() -> void:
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
