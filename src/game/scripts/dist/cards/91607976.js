// GENERATED from 91607976.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(91607976, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (500 * kit_count_per(g, {
          text: "morph counter on it",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "morph counter on it",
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
    description: "This card gains 500 ATK for each Morph Counter on it.",
  });
}, { name: "Morphtronic Clocken" });
