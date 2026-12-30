// GENERATED from 58346901.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(58346901, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon this card from your hand as a Level 1 monster.",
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
}, { name: "Infernoble Knight Oliver" });
