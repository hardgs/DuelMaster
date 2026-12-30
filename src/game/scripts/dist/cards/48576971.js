// GENERATED from 48576971.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(48576971, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Draw 1 card.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: ["battle_destroyed"],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Necklace of Command" });
