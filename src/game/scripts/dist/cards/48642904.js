// GENERATED from 48642904.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(48642904, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 1,
    event: "activated",
    description: "During your opponent's next turn after you activate this card, your opponent cannot change the battle positions of monsters, except with a card effect.",
    operation: (g) => {
    },
  });
}, { name: "Mesmeric Control" });
