// GENERATED from 24661486.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(24661486, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (300 * kit_count_per(g, {
          text: "ice counter on the field",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "ice counter on the field",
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
    description: "This card gains 300 ATK for each Ice Counter on the field.",
  });
}, { name: "Cold Enchanter" });
