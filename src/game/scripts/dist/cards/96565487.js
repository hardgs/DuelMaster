// GENERATED from 96565487.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(96565487, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If this card destroys an opponent's monster by battle, look at the top card of their Deck, then return that card to either the top or the bottom of their Deck.",
    operation: (g) => {
    },
  });
}, { name: "Blizzard Warrior" });
