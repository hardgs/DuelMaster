// GENERATED from 34225426.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(34225426, (c) => {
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
            kind: "monster",
            names: ["tearlaments"],
            isFusion: true,
          },
        },
      });
    },
    description: "Fusion Monsters and \"Tearlaments\" monsters you control gain 500 ATK.",
  });
}, { name: "Tearlaments Perlegia" });
