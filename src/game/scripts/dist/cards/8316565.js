// GENERATED from 8316565.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(8316565, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "During the Battle Phase, when a Spell/Trap Card, or monster effect, is activated while you control a \"Battlin' Boxer\" monster: Negate the activation, and if you do, destroy that card.",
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
}, { name: "Jolt Counter" });
