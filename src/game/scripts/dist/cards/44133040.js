// GENERATED from 44133040.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(44133040, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "It cannot be destroyed by battle or your opponent's card effects",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
        },
        prop: "indestructible_effect",
        dur: "end_turn",
        both: false,
      });
    },
  });
  c.activate({
    range: ["hand"],
    description: "You can pay 1000 LP",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "payLp",
        n: 1000,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "noop",
      });
    },
  });
}, { name: "Evil Eye of Selene" });
