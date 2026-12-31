// GENERATED from 17178486.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(17178486, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Activate only when the difference between both players' Life Points is 8000 or more. Both players' Life Points become 3000.",
    operation: (g) => {
    },
  });
}, { name: "Life Equalizer" });
