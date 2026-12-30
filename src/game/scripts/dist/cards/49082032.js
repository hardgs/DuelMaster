// GENERATED from 49082032.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(49082032, (c) => {
  c.continuous({
    stat: {
      atk: 800,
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
            kind: "any",
          },
        },
      });
    },
    description: "All Xyz Monsters you control gain 800 ATK.",
  });
}, { name: "Resurgam Xyz" });
