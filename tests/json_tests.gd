class_name JSONTests

static var trans := Transform3D.IDENTITY.rotated(Vector3(0.123, 0.987, 0.654), 0.345)

static func init() -> void:
	pass

static func create_array_access_each() -> String:
	var array: Array[float] = [
		trans.basis.x.x, trans.basis.x.y, trans.basis.x.z, 
		trans.basis.y.x, trans.basis.y.y, trans.basis.y.z, 
		trans.basis.z.x, trans.basis.z.y, trans.basis.z.z, 
		trans.origin.x, trans.origin.y, trans.origin.z
	]
	
	var json = JSON.stringify(array)
	return json

static func create_array_access_each_2() -> String:
	var a := trans.basis.x
	var b := trans.basis.y
	var c := trans.basis.z
	var d := trans.origin
	var array: Array[float] = [
		a.x, a.y, a.z, 
		b.x, b.y, b.z, 
		c.x, c.y, c.z, 
		d.x, d.y, d.z
	]
	
	var json = JSON.stringify(array)
	return json

static func create_array_access_each_3() -> String:
	var array := PackedVector3Array()
	array.resize(4)
	
	array[0] = trans.basis.x
	array[1] = trans.basis.y
	array[2] = trans.basis.z
	array[3] = trans.origin
	
	var json = JSON.stringify(array)
	return json

static func create_array_inserts() -> String:
	var array: Array[float] = []
	array.resize(12)
	
	_write_to_array(trans.basis.x, array, 0)
	_write_to_array(trans.basis.y, array, 3)
	_write_to_array(trans.basis.z, array, 6)
	_write_to_array(trans.origin, array, 9)
	
	var json = JSON.stringify(array)
	return json

static func create_packed_array_inserts() -> String:
	var array := PackedFloat64Array()
	array.resize(12)
	
	_write_to_packed_array(trans.basis.x, array, 0)
	_write_to_packed_array(trans.basis.y, array, 3)
	_write_to_packed_array(trans.basis.z, array, 6)
	_write_to_packed_array(trans.origin, array, 9)
	
	var json = JSON.stringify(array)
	return json

static func _write_to_array(v: Vector3, target: Array[float], offset: int) -> void:
	target[offset] = v.x
	target[offset + 1] = v.y
	target[offset + 2] = v.z

static func _write_to_packed_array(v: Vector3, target: PackedFloat64Array, offset: int) -> void:
	target[offset] = v.x
	target[offset + 1] = v.y
	target[offset + 2] = v.z
