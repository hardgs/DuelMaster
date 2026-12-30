// GENERATED from 72580321.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(72580321, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon those targets, but their effects that activate on the field cannot be activated this turn.",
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
}, { name: "Block Golem" });
