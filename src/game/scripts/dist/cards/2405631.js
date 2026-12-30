// GENERATED from 2405631.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(2405631, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can banish that opponent's monster.",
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
      });
    },
  });
}, { name: "Guoglim, Spear of the Ghoti" });
