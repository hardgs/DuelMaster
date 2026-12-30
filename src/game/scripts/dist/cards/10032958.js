// GENERATED from 10032958.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(10032958, (c) => {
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
}, { name: "Divine Dragon - Excelion" });
