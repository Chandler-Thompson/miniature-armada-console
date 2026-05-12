class_name Global

static func log(caller: String, msg: String) -> void:
	print("[%s] %s" % [caller, msg])

static func logerr(caller: String, msg: String) -> void:
	printerr("[%s] ERROR: %s" % [caller, msg])
