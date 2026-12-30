// GENERATED from 7817703.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(7817703, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "destroy this card, and take damage equal to the original ATK of the equipped monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Morphtronic Engine" });
