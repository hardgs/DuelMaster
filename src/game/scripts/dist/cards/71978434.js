// GENERATED from 71978434.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(71978434, (c) => {
  c.ignition({
    range: ["monster"],
    description: "look at your opponent's hand and banish 1 card from their hand face-up, until the End Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "revealHand",
        who: "opponent",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can send the top 3 cards of your Deck to the GY",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "mill",
        n: 3,
        who: "me",
      });
    },
  });
}, { name: "Deep Sea Minstrel" });
