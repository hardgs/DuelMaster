// GENERATED from 74823665.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(74823665, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If this card destroys an opponent's monster by battle and sends it to the GY: Inflict 1500 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 1500,
        who: "opponent",
      });
    },
  });
}, { name: "Inferno" });
