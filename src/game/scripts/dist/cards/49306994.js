// GENERATED from 49306994.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(49306994, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can destroy all Spell and Trap Cards your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "spelltrap",
          filter: {
            where: "spelltrap",
            who: "opponent",
            kind: "spelltrap",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "White Veil" });
