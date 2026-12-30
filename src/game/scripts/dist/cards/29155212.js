// GENERATED from 29155212.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(29155212, (c) => {
  c.continuous({
    stat: {
      atk: 100,
      def: 100,
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card gains 100 ATK/DEF.",
  });
}, { name: "Pumpking the King of Ghosts" });
