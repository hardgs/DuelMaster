// GENERATED from 37955049.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(37955049, (c) => {
  c.ignition({
    range: ["monster"],
    description: "this card gains 300 ATK for each, until the end of this turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
        },
        atk: 300,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Gaap the Divine Soldier" });
