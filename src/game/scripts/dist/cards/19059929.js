// GENERATED from 19059929.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(19059929, (c) => {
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
    description: "All Beast-Warrior-Type monsters you control gain 100 ATK.",
  });
}, { name: "Fire Formation - Gyokkou" });
