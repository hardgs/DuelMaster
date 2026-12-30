// GENERATED from 67808837.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(67808837, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (100 * kit_count_per(g, {
          text: "\"performapal\" card you control, during your battle phase only",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "\"performapal\" card you control, during your battle phase only",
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
    description: "This card gains 100 ATK for each \"Performapal\" card you control, during your Battle Phase only.",
  });
}, { name: "Performapal King Bear" });
