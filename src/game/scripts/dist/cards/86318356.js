// GENERATED from 86318356.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(86318356, (c) => {
  c.continuous({
    stat: {
      atk: 200,
      def: 200,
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
    description: "All Warrior and Beast-Warrior monsters on the field gain 200 ATK/DEF.",
  });
}, { name: "Sogen" });
