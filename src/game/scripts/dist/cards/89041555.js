// GENERATED from 89041555.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89041555, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "and if you do, inflict 1000 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "opponent",
      });
    },
  });
}, { name: "Blast Held by a Tribute" });
