// GENERATED from 86221741.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(86221741, (c) => {
  c.trigger({
    range: ["monster"],
    description: "inflict 1000 damage to your opponent.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      let $0, $1, $2;
      return (T($2 = (T($1 = (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: "phase_start",
        who: "me",
      }) : $0)) ? kit_check_cond(g, {
        t: "phase",
        phase: "end",
        who: "me",
      }) : $1)) ? kit_check_cond(g, {
        t: "control",
        who: "opponent",
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
          faceUp: true,
        },
        n: {
          min: 0,
          max: 0,
        },
      }) : $2);
    },
    event: "phase_start",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "opponent",
      });
    },
  });
}, { name: "Raidraptor - Ultimate Falcon" });
