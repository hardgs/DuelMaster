// ============================================================
// Passenger startup file — cPanel "Setup Node.js App".
// In cPanel set "Application startup file" to:  app.js
//
// (src/server.js starts the HTTP + WebSocket server itself and
// listens on the PORT that Passenger/cPanel provides.)
// ============================================================
import './src/server.js';
