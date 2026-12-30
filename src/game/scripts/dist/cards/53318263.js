// GENERATED from 53318263.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(53318263, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Tribute Summon this card by Tributing 1 Effect Monster.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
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
}, { name: "Bahalutiya, the Grand Radiance" });
