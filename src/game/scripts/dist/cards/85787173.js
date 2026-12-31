// GENERATED from 85787173.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(85787173, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If your LP are lower than your opponent's: Add to your hand, or Special Summon, 1 \"Elemental HERO\" monster, \"Kuriboh\" monster, or \"Neo-Spacian\" monster from your Deck or GY, with ATK less than or equal to the difference in LPs, also for the rest of this turn, you cannot activate cards, or the effect",
    condition: (g) => {
      return (g.lp(g.player) < g.lp(g.opponent));
    },
    operation: (g) => {
    },
  });
}, { name: "Generation Next" });
