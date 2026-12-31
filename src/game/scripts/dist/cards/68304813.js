// GENERATED from 68304813.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(68304813, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "When you Tribute Summon a monster using 2 or more Tributes: Draw 2 cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Precious Cards from Beyond" });
