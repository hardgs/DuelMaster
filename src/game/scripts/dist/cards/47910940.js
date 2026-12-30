// GENERATED from 47910940.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(47910940, (c) => {
  c.ignition({
    range: ["monster"],
    description: "draw 1 card.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      let $0;
      return (T($0 = kit_check_cond(g, {
        t: "phase",
        phase: "standby",
        who: "both",
      })) ? kit_check_cond(g, {
        t: "phase",
        phase: "standby",
        who: "both",
      }) : $0);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
  c.trigger({
    range: ["banished"],
    description: "This card gains 600 ATK for each, until the end of this turn.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: "banished",
      }) : $0);
    },
    mandatory: true,
    event: "banished",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
        },
        atk: 600,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Marincess Great Bubble Reef" });
