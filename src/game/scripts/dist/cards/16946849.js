// GENERATED from 16946849.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(16946849, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Each time a Counter Trap Card is activated, immediately after it resolves, Special Summon 1 \"Synthetic Seraphim Token\" (Fairy/LIGHT/Level 1/ATK 300/DEF 300).",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Synthetic Seraphim",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "LIGHT",
      });
    },
  });
}, { name: "Synthetic Seraphim" });
