// GENERATED from 69243722.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(69243722, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon it from the Graveyard.",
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
}, { name: "Gem-Knight Emerald" });
