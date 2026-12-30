// GENERATED from 7200041.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(7200041, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (800 * kit_count_per(g, {
          text: "of these counters on it",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "of these counters on it",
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
    description: "This card gains 800 ATK for each of these counters on it.",
  });
}, { name: "Metal Shooter" });
