// GENERATED from 2411269.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_applies, kit_check_cond, kit_count_per, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(2411269, (c) => {
  c.trigger({
    range: ["monster"],
    description: "Inflict 100 damage to your opponent for each Dragon.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["special_summoned"],
      }) : $0);
    },
    event: "special_summoned",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 100,
        who: "opponent",
      });
    },
  });
  c.continuous({
    stat: {
      atk: (g, t) => {
        return (200 * kit_count_per(g, {
          text: "dinosaur",
        }));
      },
      def: (g, t) => {
        return (0 * kit_count_per(g, {
          text: "dinosaur",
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
    description: "This card gains 200 ATK for each Dinosaur.",
  });
}, { name: "Agave Dragon" });
