// GENERATED from 68597372.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(68597372, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (300 * kit_count_per(g, {
          text: "xyz material attached to this card",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "xyz material attached to this card",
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
    description: "This card gains 300 ATK for each Xyz Material attached to this card.",
  });
}, { name: "Wind-Up Zenmaister" });
