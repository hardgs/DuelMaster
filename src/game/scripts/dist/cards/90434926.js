// GENERATED from 90434926.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(90434926, (c) => {
  c.ignition({
    range: ["monster"],
    description: "send them to the GY",
    condition: (g) => {
      let $0;
      return (T($0 = kit_check_cond(g, {
        t: "phase",
        phase: "draw",
        who: "me",
      })) ? kit_check_cond(g, {
        t: "phase",
        phase: "draw",
        who: "me",
      }) : $0);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Veil of Darkness" });
