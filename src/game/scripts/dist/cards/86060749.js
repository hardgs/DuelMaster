// GENERATED from 86060749.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(86060749, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Banish 3 cards from the top of your Deck, face-down;",
    operation: async (g) => {
      await kit_op(g, {
        op: "millBanish",
        n: 3,
        faceDown: true,
      });
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "target",
        },
        pos: "shuffle",
      });
    },
  });
}, { name: "Stall Turn" });
