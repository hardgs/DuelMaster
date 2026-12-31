// GENERATED from 6260554.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(6260554, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "When a Spell Card, Trap Card, or monster effect is activated: Tribute all \"Mecha Phantom Beast Tokens\" you control; negate the activation, and if you do, destroy it.",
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
}, { name: "Do a Barrel Roll" });
