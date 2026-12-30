// GENERATED from 27103517.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(27103517, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon this card in Defense Position, and if you do, it is treated as a Tuner.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "defense",
      });
    },
  });
}, { name: "Wicked Acolyte Chilam Sabak" });
