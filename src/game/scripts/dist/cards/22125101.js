// GENERATED from 22125101.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_pay, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(22125101, (c) => {
  c.trigger({
    range: ["monster"],
    description: "You can pay 1200 LP;",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["special_summoned"],
      }) : $0);
    },
    event: "special_summoned",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "payLp",
        n: 1200,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            typeInc: "Pendulum",
            exclude: "deck",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
  c.trigger({
    range: ["monster"],
    description: "destroy them.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: ["special_summoned"],
      }) : $0);
    },
    event: "special_summoned",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 2,
          max: 2,
        },
        where: "field",
        who: "both",
        filter: {
          where: "field",
          who: "both",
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
}, { name: "Beyond the Pendulum" });
