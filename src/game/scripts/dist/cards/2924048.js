// GENERATED from 2924048.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(2924048, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "Activate only if you control a \"Karakuri\" monster in face-up Defense Position. Negate the activation of an opponent's Spell/Trap Card and destroy it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: true,
      });
    },
  });
}, { name: "Karakuri Cash Shed" });
