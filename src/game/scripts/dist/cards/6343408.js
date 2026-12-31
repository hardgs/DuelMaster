// GENERATED from 6343408.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(6343408, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 1,
    event: "activated",
    description: "If 5 or more of your monsters are currently removed from play, return 3 of them to the Graveyard.",
    operation: (g) => {
    },
  });
}, { name: "Miracle Dig" });
