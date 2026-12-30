// GENERATED from 91623717.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(91623717, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "inflict 400 damage to your opponent times the Chain Link number of this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 400,
        who: "opponent",
      });
    },
  });
}, { name: "Chain Strike" });
