// GENERATED from 20032555.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(20032555, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Inflict 800 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 800,
        who: "opponent",
      });
    },
  });
}, { name: "Gimmick Puppet Egg Head" });
