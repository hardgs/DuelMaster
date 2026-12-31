// GENERATED from 59575539.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(59575539, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When this card is targeted for an attack: You can pay 800 LP; negate the attack.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Krebons" });
