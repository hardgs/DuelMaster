// GENERATED from 49328340.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(49328340, (c) => {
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
        op: "draw",
        n: 2,
        who: "me",
      });
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Spiral Spear Strike" });
