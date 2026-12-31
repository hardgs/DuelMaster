// Bridges the shared social service to the live WebSocket handler (presence + room state).
// The service stays transport-agnostic: tests and HTTP fallback get safe defaults.
const runtime = {
  isOnline: () => false,
  socketsOf: () => [],
  currentRoomOf: () => null,
  roomInfo: (roomId) => ({ roomId, state: 'gone', locked: false, players: 0, maxPlayers: 0 }),
  notify: () => {},
};

export function setSocialRuntime(hooks) {
  for (const [key, fn] of Object.entries(hooks || {})) {
    if (typeof runtime[key] === 'function' && typeof fn === 'function') runtime[key] = fn;
  }
}

export function getSocialRuntime() { return runtime; }
