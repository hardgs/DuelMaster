// GENERATED from 126218.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(126218, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Roll a six-sided die. All monsters your opponent currently controls lose ATK/DEF equal to the result x 100, until the end of this turn.",
    operation: (g) => {
    },
  });
}, { name: "Skull Dice" });
