// GENERATED from 41482598.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(41482598, (c) => {
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during your opponent's Standby Phase: Draw cards until you have 4 cards in your hand. If you do, during your next Standby Phase after that: Randomly discard the same number of cards you drew (or your entire hand, if you do not have enough cards).",
    condition: (g) => {
      return ((g.phase === "standby") && !((g.isMyTurn != null && g.isMyTurn !== false)));
    },
    operation: (g) => {
    },
  });
}, { name: "Mirage of Nightmare" });
