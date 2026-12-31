// GENERATED from 7183277.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(7183277, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    description: "During each of your End Phases: Send the top 2 cards of your Deck to the Graveyard.",
    condition: (g) => {
      return ((g.phase === "end") && g.isMyTurn);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "mill",
        who: "me",
        n: 2,
      });
    },
  });
}, { name: "Aurkus, Lightsworn Druid" });
