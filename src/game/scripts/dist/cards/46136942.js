// GENERATED from 46136942.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(46136942, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card from your hand, and if you do, your monster cannot be destroyed by that battle.",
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
}, { name: "Performapal Odd-Eyes Dissolver" });
