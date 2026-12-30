// GENERATED from 68658728.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(68658728, (c) => {
  c.continuous({
    stat: {
      atk: 500,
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
            attribute: "FIRE",
          },
        },
      });
    },
    description: "All FIRE monsters on the field gain 500 ATK.",
  });
}, { name: "Little Chimera" });
