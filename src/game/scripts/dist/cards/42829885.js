// GENERATED from 42829885.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(42829885, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Look at your opponent's hand. Select 1 card among them and return it to his/her Deck. The Deck is then shuffled.",
    operation: (g) => {
    },
  });
}, { name: "The Forceful Sentry" });
