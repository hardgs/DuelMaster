// GENERATED from 43140791.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(43140791, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If you control an Insect monster: Special Summon 2 \"Worm Tokens\" (Insect/EARTH/Level 1/ATK 0/DEF 0). You cannot Normal or Special Summon any Level 3 or 4 monsters the turn you activate this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 2,
        name: "Worm Tokens",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "EARTH",
      });
    },
  });
}, { name: "Worm Bait" });
