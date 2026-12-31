// GENERATED from 52817046.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(52817046, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Activate only if your opponent has 3 or less cards in their hand. Your opponent adds their hand to the Deck and shuffles it, then draws the same number of cards they added to the Deck.",
    condition: (g) => {
      return (len(g.hand(g.opponent)) <= 3);
    },
    operation: (g) => {
    },
  });
}, { name: "Mind Wipe" });
