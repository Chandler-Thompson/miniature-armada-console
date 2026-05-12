class_name ConsolePanel
extends Control

# Abstract base class for all moddable console panels.
# Override on_state_update() to receive state pushes from the CC Server.
# Connect this panel to ConsoleClient.state_updated in main.tscn.
#
# The data Dictionary matches the CONSOLE_STATE_UPDATE JSON schema documented
# in miniature-armada/cc_server/. Schema changes are versioned.

func on_state_update(_data: Dictionary) -> void:
	pass
