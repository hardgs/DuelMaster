// GENERATED from 7634581.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_count_per, kit_op } from '../kit.js';

export default defineCard(7634581, (c) => {
  c.ignition({
    range: ["hand"],
    description: "you can Special Summon this card from your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (1000 * kit_count_per(g, {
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
    description: "This card gains 1000 ATK for each monster your opponent controls.",
  });
}, { name: "Orichalcos Shunoros" });
