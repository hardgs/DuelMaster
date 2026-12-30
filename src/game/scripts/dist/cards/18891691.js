// GENERATED from 18891691.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(18891691, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (500 * kit_count_per(g, {
          text: "other machine-type monster on the field",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "other machine-type monster on the field",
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
    description: "This card gains 500 ATK for each other Machine-Type monster on the field.",
  });
}, { name: "Perfect Machine King" });
