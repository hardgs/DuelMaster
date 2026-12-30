// GENERATED from 46552140.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(46552140, (c) => {
  c.continuous({
    stat: {
      atk: 500,
      def: 500,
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
            race: "Rock",
          },
        },
      });
    },
    description: "All Rock monsters you control gain 500 ATK/DEF.",
  });
}, { name: "Adamancipator Laputite" });
