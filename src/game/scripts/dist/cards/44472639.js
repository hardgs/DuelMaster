// GENERATED from 44472639.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(44472639, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Inflict 600 points of damage to your opponent's Life Points for each face-up LIGHT monster on your side of the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 600,
        who: "opponent",
      });
    },
  });
}, { name: "Solar Ray" });
