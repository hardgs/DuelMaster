// GENERATED from 82108372.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(82108372, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (200 * kit_count_per(g, {
          text: "fairy-type monster in your graveyard",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "fairy-type monster in your graveyard",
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
    description: "This card gains 200 ATK for each Fairy-Type monster in your Graveyard.",
  });
}, { name: "Mudora" });
