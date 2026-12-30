// GENERATED from 28297833.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(28297833, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (100 * kit_count_per(g, {
          text: "card shuffled into the main deck by this effect",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "card shuffled into the main deck by this effect",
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
    description: "This card gains 100 ATK for each card shuffled into the Main Deck by this effect.",
  });
}, { name: "Necroface" });
