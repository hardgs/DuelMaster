// GENERATED from 2511.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(2511, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add this card to your hand, or Special Summon it.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Labrynth Cooclock" });
