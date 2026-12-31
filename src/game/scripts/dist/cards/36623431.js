// GENERATED from 36623431.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(36623431, (c) => {
  c.activate({
    range: ["grave"],
    speed: 1,
    description: "During your Draw Phase, if this card is in your Graveyard, you can add this card to your hand instead of drawing, and/or send 1 \"Koa'ki Meiru\" monster from your hand to your Graveyard to add this card to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Iron Core of Koa'ki Meiru" });
