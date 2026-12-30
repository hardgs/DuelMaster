// GENERATED from 79856792.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(79856792, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (1000 * kit_count_per(g, {
          text: "monster sent to the gy",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "monster sent to the gy",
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
    description: "this card gains 1000 ATK for each monster sent to the GY.",
  });
}, { name: "Rainbow Dragon" });
