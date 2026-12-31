// GENERATED from 38723936.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(38723936, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 1,
    event: "summoned",
    description: "When activating this card, your opponent cannot check cards in the Graveyard. Your opponent calls the name of the first monster found at the bottom of your Graveyard. If he/she calls it right, the monster is removed from play. If he/she calls it wrong, the monster is Special Summoned to your side of",
    operation: (g) => {
    },
  });
}, { name: "Question" });
