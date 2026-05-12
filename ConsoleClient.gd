class_name ConsoleClient
extends Node

signal state_updated(data: Dictionary)

# TODO [RCT 2026-05-11]: Implement WebSocket connection to CC Server on NetworkConfig.CONSOLE_SERVER_PORT.
# On message: parse JSON, emit state_updated(data).
# On disconnect: retry every NetworkConfig.RECONNECT_RETRY_INTERVAL_SEC up to NetworkConfig.RECONNECT_TIMEOUT_SEC.
# Reference WebSocketClient pattern from miniature-hex-grid prototype for implementation details.

func _ready() -> void:
	print("ConsoleClient ready — WebSocket connection not yet implemented.")
