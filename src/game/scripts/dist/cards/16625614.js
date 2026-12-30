// GENERATED from 16625614.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(16625614, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "negate the attack, and if you do, inflict damage to your opponent equal to half the current ATK of that opponent's monster.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "attack",
        who: "opponent",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Dark Sanctuary" });
