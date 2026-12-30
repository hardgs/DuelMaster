// GENERATED from 94256039.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(94256039, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "Destroy this card, and if you do, the player who activated the Spell Card at that time takes 3000 damage.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        kind: "spell",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Tower of Babel" });
