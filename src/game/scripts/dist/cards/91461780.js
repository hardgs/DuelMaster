// GENERATED from 91461780.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_applies, kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(91461780, (c) => {
  c.continuous({
    props: ["indestructible_effect"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "Cannot be destroyed by card effects, also unaffected by your opponent's activated effects during your opponent's turn.",
  });
  c.quick({
    range: ["monster"],
    description: "destroy it.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      let $0;
      return (T($0 = kit_check_cond(g, {
        t: "phase",
        phase: "battle",
        who: "me",
      })) ? kit_check_cond(g, {
        t: "phase",
        phase: "battle",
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
        where: "field",
        who: "opponent",
        filter: {
          where: "field",
          who: "opponent",
          kind: "monster",
          faceUp: false,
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
}, { name: "Blue-Eyes Ultimate Dragon, the God-Surpassing Servant" });
