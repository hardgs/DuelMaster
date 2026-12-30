// GENERATED from 52553102.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(52553102, (c) => {
  c.trigger({
    range: ["monster"],
    description: "negate the Summon",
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
        op: "toGrave",
        sel: {
          t: "event",
        },
        approx: true,
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
  c.quick({
    range: ["monster"],
    description: "Special Summon 1 \"Jurrac Meteor\" from your Extra Deck (this is treated as a Synchro Summon).",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            where: "extra",
            who: "me",
            kind: "monster",
            names: ["jurrac meteor"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Jurrac Astero" });
