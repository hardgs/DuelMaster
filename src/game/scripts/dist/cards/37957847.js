// GENERATED from 37957847.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(37957847, (c) => {
  c.continuous({
    stat: {
      atk: 500,
      def: 0,
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card gains 500 ATK.",
  });
}, { name: "Insect Princess" });
