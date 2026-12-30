// GENERATED from 36560997.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(36560997, (c) => {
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
            faceUp: true,
            names: ["koa'ki meiru"],
          },
        },
      });
    },
    description: "All face-up \"Koa'ki Meiru\" monsters you control gain 500 ATK.",
  });
}, { name: "Core Overclock" });
