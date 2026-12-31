// GENERATED from 9952083.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(9952083, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Activate as Chain Link 3 or higher: You can conduct up to 3 Normal Summons/Sets this turn, not just 1. You cannot activate this card if multiple cards with the same name, or the effects of such cards, are already activated in that Chain.",
    operation: (g) => {
    },
  });
}, { name: "Chain Summoning" });
