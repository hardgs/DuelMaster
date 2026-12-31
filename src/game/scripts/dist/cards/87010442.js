// GENERATED from 87010442.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(87010442, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "When this card attacks a face-down Defense Position monster and destroys it and sends it to the Graveyard as a result of battle, your opponent returns 1 random card from their hand to their Deck. Their Deck is then shuffled.",
    operation: (g) => {
    },
  });
}, { name: "Legacy Hunter" });
