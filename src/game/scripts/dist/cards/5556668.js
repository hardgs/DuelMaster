// GENERATED from 5556668.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(5556668, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Both players reveal their hands and add 1 card from each other's hand to their hand.",
    operation: (g) => {
    },
  });
}, { name: "Exchange" });
