// GENERATED from 13171876.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(13171876, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can send the top 3 cards of your Deck to the GY.",
    operation: async (g) => {
      await kit_op(g, {
        op: "mill",
        n: 3,
        who: "me",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can return this card to the hand, and if you do, Special Summon 1 Level 7 \"Dragonmaid\" monster from your hand or GY.",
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
}, { name: "Laundry Dragonmaid" });
