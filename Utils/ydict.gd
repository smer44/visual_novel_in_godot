extends RefCounted
class_name YDict


static func has_any(dict: Dictionary, keys: Array) -> bool:
	for key in keys:
		if dict.has(key):
			return true
	return false
