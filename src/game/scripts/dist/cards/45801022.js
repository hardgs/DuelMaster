// GENERATED from 45801022.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(45801022, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "destroyed",
    description: "If this card in its owner's possession is destroyed by your opponent's card (either by battle or by card effect): Your opponent cannot conduct their Battle Phase during their next turn.",
    operation: (g) => {
    },
  });
}, { name: "Wattlemur" });
