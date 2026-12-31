// GENERATED from 34545235.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(34545235, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 3,
    description: "Reveal 1 \"Iron Core of Koa'ki Meiru\" in your hand. Negate the activation of your opponent's Spell or Trap Card, and destroy it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: true,
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Iron Core Luster" });
