// GENERATED from 96378317.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(96378317, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "they gain 700 ATK until the end of this turn.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 99,
        },
        where: "field",
        who: "me",
        filter: {
          where: "field",
          who: "me",
          kind: "monster",
          race: "Beast",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 700,
        def: 0,
        dur: "end_turn",
      });
    },
  });
}, { name: "Tri-Brigade Rendezvous" });
