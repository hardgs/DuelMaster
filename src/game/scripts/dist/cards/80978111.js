// GENERATED from 80978111.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(80978111, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon this card from your hand to the opponent's field in Defense Position.",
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
}, { name: "Flying \"C\"" });
