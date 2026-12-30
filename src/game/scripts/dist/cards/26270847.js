// GENERATED from 26270847.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(26270847, (c) => {
  c.continuous({
    stat: {
      atk: 300,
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
            names: ["performapal"],
          },
        },
      });
    },
    description: "All \"Performapal\" monsters you control gain 300 ATK.",
  });
}, { name: "Performapal Silver Claw" });
