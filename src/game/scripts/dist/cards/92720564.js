// GENERATED from 92720564.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(92720564, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can negate the attack.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Morphtronic Boomboxen" });
