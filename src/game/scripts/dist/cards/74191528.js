// GENERATED from 74191528.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(74191528, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Each player chooses 1 card from their Deck, then each player combines it with 4 additional random cards chosen from their Deck by their opponent, then randomly selects 1 of those 5 cards to reveal and add to their hand. Shuffle the rest back into the Decks. You can only activate 1 \"Card of Fate\" per",
    operation: (g) => {
    },
  });
}, { name: "Card of Fate" });
