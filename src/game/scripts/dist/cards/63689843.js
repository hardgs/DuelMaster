// GENERATED from 63689843.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(63689843, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Inflict 700 points of damage to your opponent's Life Points. Also, inflict 300 points of damage to your opponent's Life Points for each \"Attack and Receive\" card in your Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 700,
        who: "opponent",
      });
      await kit_op(g, {
        op: "damage",
        n: 300,
        who: "opponent",
      });
    },
  });
}, { name: "Attack and Receive" });
