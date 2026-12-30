// GENERATED from 63274863.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(63274863, (c) => {
  c.trigger({
    range: ["monster"],
    description: "draw 1 card.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["summoned"],
      }) : $0);
    },
    event: "summoned",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 5,
          max: 5,
        },
        where: "grave",
        who: "me",
        filter: {
          where: "grave",
          who: "me",
          kind: "monster",
          names: ["tellarknight"],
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
}, { name: "Satellarknight Sirius" });
