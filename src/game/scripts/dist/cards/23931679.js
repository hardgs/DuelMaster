// GENERATED from 23931679.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(23931679, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "(If a player controls 2 or more, they must send some to the GY so they only control 1.) During your Main Phase: You can add from your Deck to your hand 1 \"Umi\", 1 \"Kairyu-Shin\" Spell/Trap, or 1 \"Sea Stealth\" Spell/Trap.",
    condition: (g) => {
      return ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn);
    },
    operation: (g) => {
    },
  });
}, { name: "Ocean Dragon Lord - Kairyu-Shin" });
