// GENERATED from 31086840.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(31086840, (c) => {
  c.ignition({
    range: ["monster"],
    description: "destroy that opponent's monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Number 69: Heraldry Crest - Shatter Stream" });
