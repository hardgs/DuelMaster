// GENERATED from 77622396.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(77622396, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Until the End Phase, all effects that add or subtract ATK or DEF are reversed. (Additions now subtract, and subtractions now add, instead. Multiplications and divisions, including halving/doubling, are not affected.)",
    operation: (g) => {
    },
  });
}, { name: "Reverse Trap" });
