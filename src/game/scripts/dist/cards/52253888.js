// GENERATED from 52253888.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(52253888, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can negate the attack",
    condition: (g) => {
      let $0;
      return (T($0 = kit_check_cond(g, {
        t: "phase",
        phase: "battle",
        who: "opponent",
      })) ? kit_check_cond(g, {
        t: "phase",
        phase: "battle",
        who: "opponent",
      }) : $0);
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 99,
        },
        where: "field",
        who: "opponent",
        filter: {
          where: "field",
          who: "opponent",
          kind: "monster",
          pos: "attack",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Light Law Medium" });
