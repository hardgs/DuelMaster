// GENERATED from 42216237.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(42216237, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (100 * kit_count_per(g, {
          text: "of your opponent's banished cards",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "of your opponent's banished cards",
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
    description: "This card gains 100 ATK for each of your opponent's banished cards.",
  });
}, { name: "Angel of Zera" });
