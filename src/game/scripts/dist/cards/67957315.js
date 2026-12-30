// GENERATED from 67957315.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(67957315, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can discard 1 Dragon monster to the GY;",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: {
          where: "grave",
          who: "both",
          kind: "monster",
          race: "Dragon",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
        },
        atk: 1000,
        def: 1000,
        dur: "permanent",
      });
    },
  });
}, { name: "Spirit Ryu" });
