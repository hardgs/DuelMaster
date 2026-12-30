// GENERATED from 84673574.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(84673574, (c) => {
  c.continuous({
    stat: {
      atk: 900,
      def: 900,
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card gains 900 ATK/DEF.",
  });
}, { name: "QQ Enneagon" });
