// GENERATED from 10979723.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(10979723, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (400 * kit_count_per(g, {
          text: "\"amazoness\" monster you control",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "\"amazoness\" monster you control",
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
    description: "This card gains 400 ATK for each \"Amazoness\" monster you control.",
  });
}, { name: "Amazoness Tiger" });
