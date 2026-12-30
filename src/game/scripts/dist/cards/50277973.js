// GENERATED from 50277973.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(50277973, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon this card as a Normal Monster (Level 4/ATK 1800/DEF 1000) with that Type and Attribute.",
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
}, { name: "Swamp Mirrorer" });
