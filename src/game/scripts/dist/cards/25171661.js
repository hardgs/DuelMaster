// GENERATED from 25171661.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(25171661, (c) => {
  c.ignition({
    range: ["monster"],
    description: "inflict piercing battle damage to your opponent.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "hand",
        who: "me",
        op: "=",
        n: 0,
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
    },
  });
}, { name: "Infernity Dwarf" });
