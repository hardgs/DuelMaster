// GENERATED from 74137509.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(74137509, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Roll a six-sided die. All monsters you currently control gain ATK/DEF equal to the result x 100, until the end of this turn.",
    operation: (g) => {
    },
  });
}, { name: "Graceful Dice" });
