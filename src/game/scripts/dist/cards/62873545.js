// GENERATED from 62873545.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(62873545, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (500 * kit_count_per(g, {
          text: "dragon monster you control, except this card",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "dragon monster you control, except this card",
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
    description: "This card gains 500 ATK for each Dragon monster you control, except this card.",
  });
}, { name: "Dragon Master Knight" });
