// GENERATED from 51855378.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(51855378, (c) => {
  c.ignition({
    range: ["monster"],
    description: "this card gains 400 ATK until the end of this turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
        },
        atk: 400,
        def: 0,
        dur: "end_turn",
      });
    },
  });
}, { name: "Junk Blader" });
