// GENERATED from 37750912.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(37750912, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "you can Special Summon it instead.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Stardust Illumination" });
