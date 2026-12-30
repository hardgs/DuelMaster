// GENERATED from 93260132.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(93260132, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "and if you do, inflict 500 damage to your opponent for each.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "Spell Shattering Arrow" });
