// GENERATED from 6494106.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(6494106, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "return them to the hand.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "control",
        who: "me",
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
          names: ["evil eye"],
        },
        n: {
          min: 1,
          max: 1,
        },
      });
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 0,
          max: 2,
        },
        where: "spelltrap",
        who: "me",
        filter: {
          where: "spelltrap",
          who: "me",
          kind: "spelltrap",
          names: ["evil eye of selene"],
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
}, { name: "Evil Eye Defeat" });
