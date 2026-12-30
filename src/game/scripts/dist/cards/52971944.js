// GENERATED from 52971944.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(52971944, (c) => {
  c.ignition({
    range: ["monster"],
    description: "banish that target.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
        },
        faceDown: false,
      });
    },
  });
}, { name: "Sealing Ceremony of Katon" });
