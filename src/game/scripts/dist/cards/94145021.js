// GENERATED from 94145021.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(94145021, (c) => {
  c.trigger({
    event: "added_to_hand",
    range: ["hand"],
    speed: 2,
    description: "If a card is added from the Main Deck to your opponent's hand: send this card to the GY; for the rest of this turn they cannot add/draw (log approximation).",
    condition: (g) => {
      return ((g.event.player === g.opponentOf(g.player)) && (g.event.from === "deck"));
    },
    operation: (g) => {
      g.sendToGrave(g.card, {
        reason: "cost",
      });
      g.log("Your opponent cannot add cards from the Deck to the hand for the rest of the turn (approximation).");
    },
  });
}, { name: "Droll & Lock Bird" });
