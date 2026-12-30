// GENERATED from 20216608.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(20216608, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "and if you do, draw 1 card.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: "drawn",
        who: "me",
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
  c.trigger({
    range: ["spell"],
    description: "send this card to the GY",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? kit_check_cond(g, {
        t: "event",
        event: "drawn",
        who: "me",
      }) : $0);
    },
    event: "drawn",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Tilted Try" });
