// GENERATED from 25682811.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(25682811, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (300 * kit_count_per(g, {
          text: "\"dragunity\" card equipped to this card",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "\"dragunity\" card equipped to this card",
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
    description: "This card gains 300 ATK for each \"Dragunity\" card equipped to this card.",
  });
}, { name: "Dragunity Knight - Barcha" });
