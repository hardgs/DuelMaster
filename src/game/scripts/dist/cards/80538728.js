// GENERATED from 80538728.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(80538728, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When a face-up \"Wind-Up\" monster you control is targeted for an attack: You can negate the attack.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Wind-Up Knight" });
