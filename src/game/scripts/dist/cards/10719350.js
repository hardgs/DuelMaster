// GENERATED from 10719350.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(10719350, (c) => {
  c.continuous({
    stat: {
      atk: 100,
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
            race: "Beast-Warrior",
          },
        },
      });
    },
    description: "(You can only gain this effect once per turn.) All Beast-Warrior monsters you control gain 100 ATK.",
  });
}, { name: "Fire Formation - Tensu" });
