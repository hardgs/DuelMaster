// GENERATED from 23927545.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(23927545, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (100 * kit_count_per(g, {
          text: "monster your opponent controls",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "monster your opponent controls",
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
    description: "This card gains 100 ATK for each monster your opponent controls.",
  });
}, { name: "Jurrac Protops" });
