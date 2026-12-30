// GENERATED from 47829960.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(47829960, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (300 * kit_count_per(g, {
          text: "card removed, until the end of your opponent's next turn",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "card removed, until the end of your opponent's next turn",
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
    description: "This card gains 300 ATK for each card removed, until the end of your opponent's next turn.",
  });
}, { name: "Chaosrider Gustaph" });
