// GENERATED from 46700124.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(46700124, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (100 * kit_count_per(g, {
          text: "machine-type monster on the field",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "machine-type monster on the field",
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
    description: "This card gains 100 ATK for each Machine-Type monster on the field.",
  });
}, { name: "Machine King" });
