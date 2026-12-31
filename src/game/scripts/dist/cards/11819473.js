// GENERATED from 11819473.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(11819473, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Toss a coin and apply this effect. If \"Light Barrier\" is in your Field Zone, you can choose the effect instead.\n● Heads: Add 1 card from your Deck to your hand that has a coin tossing effect, except \"Arcana Reading\".\n● Tails: Your opponent adds 1 card from their Deck to their hand.\nYou can banish th",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
      await kit_op(g, {
        op: "banish",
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
}, { name: "Arcana Reading" });
