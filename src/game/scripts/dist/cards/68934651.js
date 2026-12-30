// GENERATED from 68934651.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies, kit_check_cond, kit_count_per, kit_op } from '../kit.js';

export default defineCard(68934651, (c) => {
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (2500 * kit_count_per(g, {
          text: "counter on it during the battle phase only",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "counter on it during the battle phase only",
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
    description: "This card gains 2500 ATK for each counter on it during the Battle Phase only.",
  });
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "negate the activation, also, if this effect was activated between this card's attack declaration and the end of the Damage Step, this card can make another attack in a row.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        who: "opponent",
        kind: "monster",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Firewall Dragon Darkfluid" });
