// GENERATED from 69327790.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(69327790, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Tribute Summon this card by Tributing 1 Tribute Summoned monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Raiza the Mega Monarch" });
