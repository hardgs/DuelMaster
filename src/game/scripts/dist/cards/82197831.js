// GENERATED from 82197831.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(82197831, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (700 * kit_count_per(g, {
          text: "card discarded",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "card discarded",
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
    description: "this card gains 700 ATK for each card discarded.",
  });
}, { name: "Rampaging Smashtank Rhynosaber" });
