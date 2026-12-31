// GENERATED from 56119752.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(56119752, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Your opponent discards their entire hand, then draws 5 cards. You can only activate 1 \"Present Card\" per turn.",
    operation: (g) => {
    },
  });
}, { name: "Present Card" });
