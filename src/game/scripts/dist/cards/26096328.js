// GENERATED from 26096328.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(26096328, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can detach 1 material from this card;",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "detach",
        n: 1,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
        },
        atk: 2000,
        def: 2000,
        dur: "permanent",
      });
    },
  });
}, { name: "Superdreadnought Rail Cannon Juggernaut Liebe" });
