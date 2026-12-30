// GENERATED from 84613836.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_pay } from '../kit.js';

export default defineCard(84613836, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can reveal it;",
    condition: (g) => {
      let $0;
      return (T($0 = kit_check_cond(g, {
        t: "phase",
        phase: "draw",
        who: "both",
      })) ? kit_check_cond(g, {
        t: "phase",
        phase: "draw",
        who: "both",
      }) : $0);
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "revealSelf",
      }) === false)) {
        return false;
      }
      return true;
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
}, { name: "Swiftstrike Armor" });
