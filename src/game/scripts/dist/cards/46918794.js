// GENERATED from 46918794.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(46918794, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Inflict 1000 points of damage to your opponent's Life Points and 500 points of damage to your Life Points.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "opponent",
      });
    },
  });
}, { name: "Tremendous Fire" });
