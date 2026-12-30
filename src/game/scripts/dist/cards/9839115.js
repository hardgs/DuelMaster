// GENERATED from 9839115.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per, kit_op } from '../kit.js';

export default defineCard(9839115, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (300 * kit_count_per(g, {
          text: "level that the non-tuners used had",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "level that the non-tuners used had",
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
    description: "this card gains 300 ATK for each Level that the non-Tuners used had",
  });
  c.ignition({
    range: ["monster"],
    description: "inflict 300 damage to your opponent for each Level that the Tuner used had.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 300,
        who: "opponent",
      });
    },
  });
}, { name: "Vagnawa the Moon-Eating Dragon" });
