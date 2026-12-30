// GENERATED from 5592689.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(5592689, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can Special Summon this card from your Graveyard in face-up Attack Position.",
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
}, { name: "Samsara Lotus" });
