// GENERATED from 35011819.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(35011819, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "You can negate the activation, then the player whose effect activation was negated draws 1 card.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: "summoned",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "By Order of the Emperor" });
