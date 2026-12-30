// GENERATED from 85754829.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(85754829, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (300 * kit_count_per(g, {
          text: "worm counter on it",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "worm counter on it",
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
    description: "This card gains 300 ATK for each Worm Counter on it.",
  });
}, { name: "Worm Gulse" });
