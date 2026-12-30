// GENERATED from 85519211.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(85519211, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Inflict 1000 damage to your opponent for each face-up \"Mine Golem\" on your side of the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "opponent",
      });
    },
  });
}, { name: "Minefield Eruption" });
