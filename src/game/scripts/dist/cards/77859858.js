// GENERATED from 77859858.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(77859858, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "inflict 3000 damage to the player who controlled it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 3000,
        who: "opponent",
      });
    },
  });
}, { name: "Destructive Draw" });
