// GENERATED from 63845230.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per, kit_op } from '../kit.js';

export default defineCard(63845230, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (100 * kit_count_per(g, {
          text: "face-down banished card",
        }));
      },
      def: (g, t) => {
        return (100 * kit_count_per(g, {
          text: "face-down banished card",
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
    description: "This card gains 100 ATK/DEF for each face-down banished card.",
  });
  c.ignition({
    range: ["monster"],
    description: "You can banish that opponent's monster, face-down.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Eater of Millions" });
