// GENERATED from 84677654.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(84677654, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Declare a Level between 1 and 12; each player tosses a coin, and if both are Heads, the Levels of all face-up monsters you currently control become the declared Level. If both are tails, you lose Life Points equal to the declared Level x 500.",
    operation: (g) => {
    },
  });
}, { name: "BIG Win!?" });
