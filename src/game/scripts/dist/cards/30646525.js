// GENERATED from 30646525.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(30646525, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (100 * kit_count_per(g, {
          text: "monster destroyed by this effect",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "monster destroyed by this effect",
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
    description: "This card gains 100 ATK for each monster destroyed by this effect.",
  });
}, { name: "Garlandolf, King of Destruction" });
