// GENERATED from 36039163.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(36039163, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "When this card is sent directly from your Deck to the Graveyard by an effect of a card controlled by your opponent, unite your Graveyard cards and your own Deck, shuffle them and form a new Deck.",
    operation: (g) => {
    },
  });
}, { name: "Penguin Knight" });
