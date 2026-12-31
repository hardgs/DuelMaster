// GENERATED from 51412776.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(51412776, (c) => {
  c.activate({
    range: ["grave"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "all",
    },
    description: "Add 1 \"Noble Knight\" monster or 1 \"Noble Arms\" card from your Deck or GY to your hand. If your \"Noble Knight\" monster equipped with a \"Noble Arms\" Equip Spell is destroyed by battle and sent to the GY, while this card is in your GY: You can add this card to your hand.",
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
    },
  });
}, { name: "Heritage of the Chalice" });
