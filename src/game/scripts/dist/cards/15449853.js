// GENERATED from 15449853.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(15449853, (c) => {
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
            race: "Fairy",
          },
        },
      });
    },
    description: "Fairy monsters on the field gain 300 ATK/DEF.",
  });
}, { name: "The Sanctum of Parshath" });
