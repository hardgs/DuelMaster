// GENERATED from 91237821.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(91237821, (c) => {
  c.continuous({
    stat: {
      atk: 1000,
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
    description: "Tribute Summoned monsters you control gain 1000 ATK.",
  });
}, { name: "Clown Crew Fiends" });
