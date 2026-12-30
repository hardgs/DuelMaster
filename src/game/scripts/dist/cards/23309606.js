// GENERATED from 23309606.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(23309606, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (200 * kit_count_per(g, {
          text: "monster your opponent controls",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "monster your opponent controls",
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
    description: "This card gains 200 ATK for each monster your opponent controls.",
  });
}, { name: "Infernal Incinerator" });
