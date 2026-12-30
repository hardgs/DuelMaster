// GENERATED from 50532786.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(50532786, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (300 * kit_count_per(g, {
          text: "face-up water monster you control, except this card",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "face-up water monster you control, except this card",
        }));
      },
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card gains 300 ATK for each face-up WATER monster you control, except this card.",
  });
}, { name: "Jawsman" });
