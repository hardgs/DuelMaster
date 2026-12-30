// GENERATED from 84592800.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(84592800, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (800 * kit_count_per(g, {
          text: "equip card equipped to it",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "equip card equipped to it",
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
    description: "This card gains 800 ATK for each Equip Card equipped to it.",
  });
}, { name: "Morphtronic Videon" });
