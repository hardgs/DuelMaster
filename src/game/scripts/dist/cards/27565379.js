// GENERATED from 27565379.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(27565379, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon this card in Defense Position, but banish it when it leaves the field.",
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
}, { name: "Battlewasp - Azusa the Ghost Bow" });
