// GENERATED from 84055227.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(84055227, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (200 * kit_count_per(g, {
          text: "spell counter on it",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "spell counter on it",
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
    description: "This card gains 200 ATK for each Spell Counter on it.",
  });
}, { name: "Maiden of Macabre" });
