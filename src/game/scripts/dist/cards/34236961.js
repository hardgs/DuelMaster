// GENERATED from 34236961.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(34236961, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Each Player reveals 1 card from their hand. If one card is higher Level than the other, the card with the lower Level is sent to the Graveyard, and the player who revealed it takes 1000 damage. (Non-Monster Cards are treated as Level 0.)",
    operation: (g) => {
    },
  });
}, { name: "Ante" });
