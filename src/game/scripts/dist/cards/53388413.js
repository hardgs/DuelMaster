// GENERATED from 53388413.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(53388413, (c) => {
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
            names: ["saber"],
          },
        },
      });
    },
    description: "All face-up \"Saber\" monsters you control gain 400 ATK.",
  });
}, { name: "Commander Gottoms, Swordmaster" });
