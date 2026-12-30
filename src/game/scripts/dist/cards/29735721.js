// GENERATED from 29735721.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(29735721, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Discard 2 cards from your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 2,
        who: "me",
      });
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
      await kit_op(g, {
        op: "revealHand",
        who: "opponent",
      });
    },
  });
}, { name: "Spell Vanishing" });
