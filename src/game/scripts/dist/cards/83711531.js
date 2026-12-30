// GENERATED from 83711531.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(83711531, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon this card from your hand.",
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
}, { name: "Red-Eyes Metal Claws Dragon" });
