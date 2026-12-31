// GENERATED from 51790181.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(51790181, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Select 2 cards from the Graveyard(s), and shuffle them into their owner's Deck(s). After activation, remove this card from play instead of sending it to the Graveyard. You can only activate 1 \"Pot of Benevolence\" per turn.",
    operation: (g) => {
    },
  });
}, { name: "Pot of Benevolence" });
