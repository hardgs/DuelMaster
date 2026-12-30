// GENERATED from 33767325.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(33767325, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Inflict 1000 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "opponent",
      });
    },
  });
}, { name: "Meteor of Destruction" });
