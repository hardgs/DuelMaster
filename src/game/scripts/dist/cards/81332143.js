// GENERATED from 81332143.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(81332143, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Offer your opponent a handshake. If they accept your handshake, each player's Life Points become half the combined Life Points of both players. If you have \"Unity\" in your hand and show it to your opponent, they must accept the handshake.",
    operation: (g) => {
    },
  });
}, { name: "Yu-Jo Friendship" });
