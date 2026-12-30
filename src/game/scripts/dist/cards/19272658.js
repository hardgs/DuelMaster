// GENERATED from 19272658.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(19272658, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "You can banish this card from your GY",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: "sent_to_grave",
        who: "opponent",
      });
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
        from: "grave",
      }) === false)) {
        return false;
      }
      return true;
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "extra",
        who: "both",
        filter: {
          where: "extra",
          who: "both",
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "target",
        },
        pos: "toggle",
      });
    },
  });
}, { name: "Xyz Bento" });
