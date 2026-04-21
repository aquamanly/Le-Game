extends Node

signal flag_changed(flag: StringName, value: Variant)

var flags: Dictionary = {}


func set_flag(flag: StringName, value: Variant = true) -> void:
	flags[flag] = value
	flag_changed.emit(flag, value)


func get_flag(flag: StringName, default: Variant = false) -> Variant:
	return flags.get(flag, default)


func has_flag(flag: StringName) -> bool:
	return flags.has(flag) and flags[flag]


func clear_flag(flag: StringName) -> void:
	if flags.erase(flag):
		flag_changed.emit(flag, null)


func clear_all() -> void:
	flags.clear()
