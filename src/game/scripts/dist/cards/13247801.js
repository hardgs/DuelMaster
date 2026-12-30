// GENERATED from 13247801.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(13247801, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "add it to your hand.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "control",
          who: "opponent",
          filter: {
            where: "field",
            who: "me",
            kind: "monster",
            race: "Machine",
            levelMax: 6,
          },
          n: {
            min: 1,
            max: 1,
          },
        }, {
          t: "event",
          event: "destroyed",
        }],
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
          race: "Machine",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Machina Defense Perimeter" });
