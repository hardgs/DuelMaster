// GENERATED from 52222372.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(52222372, (c) => {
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
            kind: "any",
            faceUp: true,
            names: ["genex"],
          },
        },
      });
    },
    description: "All face-up \"Genex\" monsters you control gain 400 ATK.",
  });
}, { name: "Genex Turbine" });
