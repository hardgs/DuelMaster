// GENERATED from 2191144.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(2191144, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (300 * kit_count_per(g, {
          text: "xyz material attached to a monster on the field",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "xyz material attached to a monster on the field",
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
    description: "this card gains 300 ATK for each Xyz Material attached to a monster on the field.",
  });
}, { name: "Night Papilloperative" });
