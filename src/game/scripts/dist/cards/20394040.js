// GENERATED from 20394040.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(20394040, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (500 * kit_count_per(g, {
          text: "\"swamp battleguard\" you control",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "\"swamp battleguard\" you control",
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
    description: "This card gains 500 ATK for each \"Swamp Battleguard\" you control.",
  });
}, { name: "Lava Battleguard" });
