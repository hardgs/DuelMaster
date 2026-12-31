// GENERATED from 97926515.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(97926515, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If your LP is lower than your opponent's: Reveal 3 Beast monsters with 300 ATK and 100 DEF from your Deck, your opponent chooses 1 for you to add to your hand, and you shuffle the rest back into your Deck.",
    condition: (g) => {
      return (g.lp(g.player) < g.lp(g.opponent));
    },
    operation: (g) => {
    },
  });
}, { name: "Emerging Emergency Rescute Rescue" });
