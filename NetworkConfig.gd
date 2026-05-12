class_name NetworkConfig

# Must match NetworkConfig.CONSOLE_SERVER_PORT in miniature-armada (Repo 1).
# TODO [RCT 2026-05-11]: Confirm final port number before first integration test.
const CONSOLE_SERVER_PORT: int = 9001

const RECONNECT_TIMEOUT_SEC: float = 30.0
const RECONNECT_RETRY_INTERVAL_SEC: float = 3.0
