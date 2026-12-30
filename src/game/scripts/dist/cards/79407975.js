// GENERATED from 79407975.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per } from '../kit.js';

export default defineCard(79407975, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (500 * kit_count_per(g, {
          text: "card banished this way",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "card banished this way",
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
    description: "this card gains 500 ATK for each card banished this way.",
  });
}, { name: "Rainbow Dark Dragon" });
