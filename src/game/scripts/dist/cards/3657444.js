// GENERATED from 3657444.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(3657444, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "You can banish this card;",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
      });
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
        from: "any",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "draw 2 cards.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "me",
        filter: {
          where: "field",
          who: "me",
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "me",
      });
    },
  });
}, { name: "Cyber Valley" });
