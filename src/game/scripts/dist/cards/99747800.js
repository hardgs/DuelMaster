// GENERATED from 99747800.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(99747800, (c) => {
  c.continuous({
    stat: {
      atk: 700,
      def: 0,
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card gains 700 ATK.",
  });
}, { name: "Legendary Fiend" });
