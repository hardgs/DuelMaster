// GENERATED from 18861006.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(18861006, (c) => {
  c.ignition({
    range: ["hand"],
    description: "you can Special Summon this card (from your hand), and if you do, it can attack directly this turn.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "controlCompare",
        who: "opponent",
        filter: {
          kind: "monster",
          where: "monster",
        },
        op: ">",
      });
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
}, { name: "Crimson Firewing Pegasus" });
