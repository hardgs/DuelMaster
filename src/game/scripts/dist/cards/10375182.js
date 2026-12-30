// GENERATED from 10375182.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(10375182, (c) => {
  c.continuous({
    stat: {
      atk: 400,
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
            race: "Warrior",
          },
        },
      });
    },
    description: "All Warrior monsters you control gain 400 ATK.",
  });
}, { name: "Command Knight" });
