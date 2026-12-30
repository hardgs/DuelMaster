// GENERATED from 63883999.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(63883999, (c) => {
  c.continuous({
    stat: {
      atk: 500,
      def: 0,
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
            race: "Fiend",
          },
        },
      });
    },
    description: "All Fiend-Type monsters you control gain 500 ATK.",
  });
}, { name: "Archfiend Palabyrinth" });
