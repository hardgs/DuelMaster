// GENERATED from 49905576.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(49905576, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "gain 1000 LP, and if you do, if \"The Sanctuary in the Sky\" is on the field, destroy 1 card your opponent controls.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        kind: "trap",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "heal",
        n: 1000,
        who: "me",
      });
    },
  });
}, { name: "Meltiel, Sage of the Sky" });
