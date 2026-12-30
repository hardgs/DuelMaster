// GENERATED from 8057630.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(8057630, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "destroy that monster.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "event",
          event: ["destroyed", "battle_destroyed"],
        }, {
          t: "event",
          event: "left_field",
        }],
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
}, { name: "Core Reinforcement" });
