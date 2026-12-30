// GENERATED from 13758665.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(13758665, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Negate the effect of your opponent's first Trap Card or effect that resolves each turn while you control a Spellcaster monster",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Magician's Left Hand" });
