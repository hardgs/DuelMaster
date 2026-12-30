// GENERATED from 65285459.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(65285459, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can negate the attack, and if you do, move that monster you control to another of your Main Monster Zones.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
    },
  });
}, { name: "Sunavalon Dryanome" });
