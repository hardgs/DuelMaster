// GENERATED from 85747929.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(85747929, (c) => {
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
            attribute: "LIGHT",
          },
        },
      });
    },
    description: "Other LIGHT monsters you control gain 500 ATK.",
  });
}, { name: "Galaxy Photon Dragon" });
