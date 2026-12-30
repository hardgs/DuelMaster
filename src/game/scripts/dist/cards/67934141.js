// GENERATED from 67934141.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per, kit_op } from '../kit.js';

export default defineCard(67934141, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (1000 * kit_count_per(g, {
          text: "face-up fire monster on the field, except this card",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "face-up fire monster on the field, except this card",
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
    description: "This card gains 1000 ATK for each face-up FIRE monster on the field, except this card.",
  });
  c.ignition({
    range: ["monster"],
    description: "inflict 500 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "Ultimate Baseball Kid" });
