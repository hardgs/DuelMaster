// GENERATED from 26046205.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(26046205, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When this face-up Attack Position card is targeted for an attack: Draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Vengeful Shinobi" });
