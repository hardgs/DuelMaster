// GENERATED from 98266377.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(98266377, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (200 * kit_count_per(g, {
          text: "\"elemental hero\" monster you control",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "\"elemental hero\" monster you control",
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
    description: "This card gains 200 ATK for each \"Elemental HERO\" monster you control.",
  });
}, { name: "Elemental HERO Heat" });
