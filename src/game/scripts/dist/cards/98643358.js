// GENERATED from 98643358.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(98643358, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "inflict 500 damage to your opponent for each WATER monster destroyed and sent to the Graveyard by this effect.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "Diamond Dust" });
