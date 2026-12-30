// GENERATED from 20529766.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_op } from '../kit.js';

export default defineCard(20529766, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Negate the effect of a Spell or Trap Card that targets this 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
  c.continuous({
    stat: {
      atk: 1000,
      def: 0,
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card gains 1000 ATK.",
  });
}, { name: "Super-Electromagnetic Voltech Dragon" });
