// GENERATED from 54903668.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(54903668, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "When a Spell/Trap Card, or monster effect, is activated while you control at least 1 \"Yosenju\" card, and all face-up monsters you control are \"Yosenju\" monsters: Negate the activation, and if you do, destroy that card.",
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
}, { name: "Yosenjus' Secret Move" });
