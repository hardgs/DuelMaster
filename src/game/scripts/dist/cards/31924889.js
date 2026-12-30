// GENERATED from 31924889.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per, kit_op, kit_target } from '../kit.js';

export default defineCard(31924889, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (1000 * kit_count_per(g, {
          text: "spell counter on it",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "spell counter on it",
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
    description: "This card gains 1000 ATK for each Spell Counter on it.",
  });
  c.ignition({
    range: ["monster"],
    description: "destroy that target.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "opponent",
        filter: {
          where: "field",
          who: "opponent",
          kind: "any",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Arcanite Magician" });
