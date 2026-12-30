// GENERATED from 69514125.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(69514125, (c) => {
  c.ignition({
    range: ["monster"],
    description: "change that target's battle position.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "opponent",
        filter: {
          where: "field",
          who: "opponent",
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
        sel: {
          t: "target",
        },
        pos: "toggle",
      });
    },
  });
  c.trigger({
    range: ["monster"],
    description: "inflict piercing battle damage to your opponent.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: "attack_declared",
      }) : $0);
    },
    mandatory: true,
    event: "attack_declared",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "self",
        },
        prop: "piercing",
        dur: "permanent",
      });
    },
  });
}, { name: "Avenging Knight Parshath" });
