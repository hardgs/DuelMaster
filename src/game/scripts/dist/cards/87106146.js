// GENERATED from 87106146.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(87106146, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon that target.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: "damage_dealt",
        who: "me",
      });
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          where: "grave",
          who: "me",
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Damage Gate" });
