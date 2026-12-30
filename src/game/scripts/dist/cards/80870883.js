// GENERATED from 80870883.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_pay } from '../kit.js';

export default defineCard(80870883, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can reveal this card in your hand;",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "revealSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "self",
        },
        pos: "shuffle",
      });
    },
  });
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "You can negate the activation",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        who: "opponent",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Red-Eyes Black Fullmetal Dragon" });
