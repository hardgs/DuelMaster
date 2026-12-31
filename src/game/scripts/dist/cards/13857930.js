// GENERATED from 13857930.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(13857930, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When this card attacks or is attacked, draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Neo-Spacian Twinkle Moss" });
