// GENERATED from 17484499.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(17484499, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "activated",
    description: "If both players have 15 or more cards in their Graveyards: Pay 1000 LP; each player swaps the cards in their Graveyard with the cards in their Deck, then shuffles their Deck. You can only activate 1 \"Exchange of the Spirit\" per Duel.",
    operation: (g) => {
    },
  });
}, { name: "Exchange of the Spirit" });
