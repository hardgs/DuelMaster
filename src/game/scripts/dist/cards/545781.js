// GENERATED from 545781.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(545781, (c) => {
  c.quick({
    range: ["monster"],
    description: "You can Special Summon this card from your hand, then apply 1 of these effects.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Mahaama the Fairy Dragon" });
