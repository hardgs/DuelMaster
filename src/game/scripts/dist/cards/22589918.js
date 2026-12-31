// GENERATED from 22589918.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(22589918, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Add all cards in your hand to your Deck and shuffle it. Then draw the same number of cards that you added to your Deck.",
    operation: (g) => {
    },
  });
}, { name: "Reload" });
