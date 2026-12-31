// GENERATED from 65703851.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(65703851, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 3,
    description: "When a monster effect is activated in the hand or GY: Negate the activation, and if you do, banish it.",
    condition: (g) => {
      return (g.chainLink != null);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
      });
      await kit_op(g, {
        op: "banish",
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
}, { name: "Debunk" });
