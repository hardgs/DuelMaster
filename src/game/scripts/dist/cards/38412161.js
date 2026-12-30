// GENERATED from 38412161.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(38412161, (c) => {
  c.trigger({
    range: ["grave"],
    description: "banish it.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "equipped")) ? kit_check_cond(g, {
        t: "event",
        event: "sent_to_grave",
      }) : $0);
    },
    event: "sent_to_grave",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "opponent",
        filter: {
          where: "grave",
          who: "opponent",
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
        },
        faceDown: false,
      });
    },
  });
}, { name: "Chow Sai the Ghost Stopper" });
