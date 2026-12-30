// GENERATED from 27551.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(27551, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon it in Attack Position.",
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
          atkMax: 1000,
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
  c.trigger({
    range: ["spell"],
    description: "destroy this card.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "equipped")) ? kit_check_cond(g, {
        t: "event",
        event: "destroyed",
      }) : $0);
    },
    mandatory: true,
    event: "destroyed",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Limit Reverse" });
