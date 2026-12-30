// GENERATED from 42461852.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_op } from '../kit.js';

export default defineCard(42461852, (c) => {
  c.continuous({
    stat: {
      atk: 500,
      def: 500,
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            where: "field",
            kind: "any",
          },
        },
      });
    },
    description: "All linked monsters on the field gain 500 ATK/DEF.",
  });
  c.activate({
    range: ["hand"],
    description: "return it to the Extra Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toExtra",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Cynet Storm" });
