// GENERATED from 46404281.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(46404281, (c) => {
  c.ignition({
    range: ["monster"],
    description: "inflict 500 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "Laval Magma Cannoneer" });
