// GENERATED from 29330706.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(29330706, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (500 * kit_count_per(g, {
          text: "equip card equipped to this card",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "equip card equipped to this card",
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
    description: "This card gains 500 ATK for each Equip Card equipped to this card.",
  });
}, { name: "Armed Protector Dragon" });
