// GENERATED from 53623827.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(53623827, (c) => {
  c.continuous({
    stat: {
      atk: 600,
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
          },
        },
      });
    },
    description: "All face-up Synchro Monsters you control gain 600 ATK.",
  });
}, { name: "Top Runner" });
