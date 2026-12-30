// GENERATED from 26304459.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(26304459, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (200 * kit_count_per(g, {
          text: "card removed from play by this effect",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "card removed from play by this effect",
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
    description: "This card gains 200 ATK for each card removed from play by this effect.",
  });
}, { name: "Ancient Flamvell Deity" });
