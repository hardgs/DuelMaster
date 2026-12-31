// GENERATED from 93437091.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(93437091, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Reveal 3 cards from your Deck that each meets at least 1 of the criteria listed below, your opponent randomly picks 1 for you to add to your hand, and you shuffle the rest into your Deck. You can only activate 1 \"Bingo Machine, Go!!!\" per turn.\n● \"Blue-Eyes\" monster\n● Spell/Trap that specifically li",
    operation: (g) => {
    },
  });
}, { name: "Bingo Machine, Go!!!" });
