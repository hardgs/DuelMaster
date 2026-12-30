// GENERATED from 65301952.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(65301952, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (200 * kit_count_per(g, {
          text: "spell card in your graveyard",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "spell card in your graveyard",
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
    description: "This card gains 200 ATK for each Spell Card in your Graveyard.",
  });
}, { name: "Alchemic Magician" });
