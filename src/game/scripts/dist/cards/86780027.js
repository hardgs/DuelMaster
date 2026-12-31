// GENERATED from 86780027.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(86780027, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If you have only 1 original Type of monster in your Graveyard, all monsters you control with the same Type gain 800 ATK.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "cards",
          who: "me",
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
        atk: 800,
        dur: "end_turn",
      });
    },
  });
}, { name: "Solidarity" });
