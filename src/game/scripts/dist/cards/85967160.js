// GENERATED from 85967160.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(85967160, (c) => {
  c.ignition({
    range: ["monster"],
    description: "inflict piercing battle damage to your opponent.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "lpCompare",
        op: ">",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "self",
        },
        prop: "piercing",
        dur: "permanent",
      });
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "self",
        },
        atk: 1000,
        def: 0,
        dur: "permanent",
      });
    },
  });
}, { name: "Aromage Bergamot" });
