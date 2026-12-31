// GENERATED from 61032879.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(61032879, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Each time you Synchro Summon a Synchro Monster, inflict 500 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "Synchronized Realm" });
