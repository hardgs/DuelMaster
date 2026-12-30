// GENERATED from 3381441.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(3381441, (c) => {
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
            kind: "any",
            names: ["gravekeeper's"],
          },
        },
      });
    },
    description: "All \"Gravekeeper's\" monsters on the field gain 200 ATK/DEF.",
  });
}, { name: "Gravekeeper's Priestess" });
