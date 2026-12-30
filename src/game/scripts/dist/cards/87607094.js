// GENERATED from 87607094.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(87607094, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "Negate the activation, and if you do, Set that card face-down on your opponent's field, but it cannot be activated this turn.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        who: "opponent",
        kind: "spell",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Borrel Reboot" });
