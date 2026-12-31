// GENERATED from 38430673.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(38430673, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "If you control \"Macro Cosmos\": Inflict 300 damage to your opponent and destroy all monsters on the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 300,
        who: "opponent",
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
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
}, { name: "Grand Convergence" });
