// GENERATED from 55034079.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(55034079, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon it, but its effects are negated, also it is banished when it leaves the field.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_check_cond(g, {
        t: "phase",
        phase: "main1",
        who: "me",
      })) ? kit_check_cond(g, {
        t: "phase",
        phase: "main1",
        who: "me",
      }) : $0);
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          where: "grave",
          who: "me",
          kind: "monster",
          names: ["rokket"],
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Link Turret" });
