extends RefCounted
class_name PP


static func without_key(obj, excluded_key) -> String:
	if obj == null:
		return "~null~"
	var data: Dictionary = obj
	var parts: Array[String] = []

	for key in data.keys():
		if key == excluded_key:
			continue

		# Use var_to_str(...) if you want a more "serialized" style.
		parts.append("%s: %s" % [str(key), str(data[key])])

	return "{%s}" % ", ".join(parts)
