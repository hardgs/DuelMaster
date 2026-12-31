// GENERATED from 14342283.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(14342283, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "All Tokens in Attack Position gain 1000 ATK, also they cannot be destroyed by battle.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: {
            isToken: true,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 1000,
        dur: "end_turn",
      });
    },
  });
}, { name: "Token Stampede" });
