// GENERATED from 17550376.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(17550376, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (500 * kit_count_per(g, {
          text: "monster your opponent currently controls, until the end of this turn",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "monster your opponent currently controls, until the end of this turn",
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
    description: "this card gains 500 ATK for each monster your opponent currently controls, until the end of this turn.",
  });
}, { name: "Nemleria Dream Defender - Oreiller" });
