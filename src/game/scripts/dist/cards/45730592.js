// GENERATED from 45730592.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(45730592, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 3,
    description: "When a monster effect is activated, while you control an \"Adamancipator\" Synchro Monster: Negate the activation, and if you do, destroy it.",
    condition: (g) => {
      return (g.chainLink != null);
    },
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
}, { name: "Adamancipator Resonance" });
