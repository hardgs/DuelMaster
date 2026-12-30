// GENERATED from 66712593.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(66712593, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Negate the effect of an Effect Monster that this card destroyed by battle.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Element Soldier" });
