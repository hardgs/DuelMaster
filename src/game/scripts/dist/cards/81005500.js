// GENERATED from 81005500.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per, kit_op } from '../kit.js';

export default defineCard(81005500, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (800 * kit_count_per(g, {
          text: "zombie monster currently in your gy",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "zombie monster currently in your gy",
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
    description: "This card gains 800 ATK for each Zombie monster currently in your GY.",
  });
  c.ignition({
    range: ["monster"],
    description: "Inflict 500 damage to your opponent for each Zombie monster in your GY.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "Ween, the Spirit of Treats" });
