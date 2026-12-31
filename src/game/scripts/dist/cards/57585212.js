// GENERATED from 57585212.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(57585212, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "You can only activate this card while your Life Points are lower than your opponent's Life Points and the difference is 7000 points or more. Both players' Life Points become 0.",
    operation: (g) => {
    },
  });
}, { name: "Self-Destruct Button" });
