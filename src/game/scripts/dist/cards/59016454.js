// GENERATED from 59016454.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(59016454, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "inflict 500 damage to your opponent for each monster destroyed, also for the rest of this turn after this card resolves, the first time each monster you control that mentions \"Shining Sarcophagus\" would be destroyed by battle or card effect, it is not destroyed.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "attack",
        who: "opponent",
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
}, { name: "Dark Magic Mirror Force" });
