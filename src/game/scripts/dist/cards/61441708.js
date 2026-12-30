// GENERATED from 61441708.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(61441708, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon this card from the GY.",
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
}, { name: "Sacred Phoenix of Nephthys" });
