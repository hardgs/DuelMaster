// GENERATED from 22180094.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(22180094, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "return this card to the hand, and if you do, Special Summon 1 \"S-Force\" monster from your Deck in Defense Position, except \"S-Force Rappa Chiyomaru\".",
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
}, { name: "S-Force Rappa Chiyomaru" });
