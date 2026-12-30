// GENERATED from 98153934.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(98153934, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "inflict 500 damage to your opponent immediately after it resolves.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        who: "opponent",
        kind: "monster",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "Phantom Knights' Spear" });
