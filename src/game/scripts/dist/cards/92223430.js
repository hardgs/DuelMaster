// GENERATED from 92223430.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(92223430, (c) => {
  c.continuous({
    stat: {
      atk: 300,
      def: 300,
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            where: "field",
            kind: "monster",
            race: "Beast",
            attribute: "WIND",
          },
        },
      });
    },
    description: "All WIND Winged Beast monsters on the field gain 300 ATK/DEF.",
  });
}, { name: "Elborz, the Sacred Lands of Simorgh" });
