// GENERATED from 90880453.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(90880453, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "inflict piercing battle damage to your opponent.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "attack",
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
        op: "noBattleDamage",
        who: "me",
      });
    },
  });
}, { name: "Elfnotes: A Plea for Help" });
