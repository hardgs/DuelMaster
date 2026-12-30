// GENERATED from 32588805.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(32588805, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (300 * kit_count_per(g, {
          text: "face-up spell/trap card you control",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "face-up spell/trap card you control",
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
    description: "This card gains 300 ATK for each face-up Spell/Trap Card you control.",
  });
}, { name: "The Despair Uranus" });
