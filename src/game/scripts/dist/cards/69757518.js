// GENERATED from 69757518.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(69757518, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (1000 * kit_count_per(g, {
          text: "xyz material attached to it",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "xyz material attached to it",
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
    description: "This card gains 1000 ATK for each Xyz Material attached to it.",
  });
}, { name: "Number C5: Chaos Chimera Dragon" });
