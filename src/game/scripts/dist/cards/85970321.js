// GENERATED from 85970321.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(85970321, (c) => {
  c.trigger({
    range: ["monster"],
    description: "Return it to the hand.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      let $0, $1;
      return (T($1 = (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: "phase_start",
        who: "me",
      }) : $0)) ? kit_check_cond(g, {
        t: "phase",
        phase: "end",
        who: "me",
      }) : $1);
    },
    mandatory: true,
    event: "phase_start",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
        },
      });
    },
  });
  c.continuous({
    range: ["monster", "spell", "field"],
    props: ["lock_all"],
    description: "your opponent cannot activate cards or effects when a \"Yosenju\" monster(s) is Normal or Special Summoned.",
  });
  c.ignition({
    range: ["monster"],
    description: "You can draw 1 card.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "control",
        who: "me",
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
          names: ["yosenju"],
        },
        n: {
          min: 1,
          max: 1,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Yosenju Izna" });
