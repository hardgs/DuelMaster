// GENERATED from 87772572.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(87772572, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon this card as a Normal Monster (Level 4/ATK 0/DEF 2200) with that Type and Attribute.",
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
}, { name: "Quantum Cat" });
