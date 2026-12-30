// GENERATED from 44161893.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_check_cond, kit_count_per, kit_op } from '../kit.js';

export default defineCard(44161893, (c) => {
  c.ignition({
    range: ["grave"],
    description: "You can Special Summon 2 Level 4 \"Salamangreat\" monsters from your GY, including this card, but negate their effects, and if you do, immediately after this effect resolves, Xyz Summon 1 \"Salamangreat\" Xyz Monster, using only those 2 monsters.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "selfLocation",
        where: "grave",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
            names: ["salamangreat"],
            level: 4,
            isXyz: true,
          },
          n: {
            min: 2,
            max: 2,
          },
        },
        pos: "attack",
      });
    },
  });
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (300 * kit_count_per(g, {
          text: "material attached to it",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "material attached to it",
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
    description: "This card gains 300 ATK for each material attached to it.",
  });
}, { name: "Salamangreat Zebroid X" });
