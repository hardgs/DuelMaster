// GENERATED from 12183332.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(12183332, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Pay 300 Life Points to use this card's effect. Shuffle either your or your opponent's Deck. You can only use this effect during your turn, once per turn.",
    operation: (g) => {
    },
  });
}, { name: "Card Shuffle" });
