// GENERATED from 14255590.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(14255590, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    description: "During your opponent's Standby Phase, send 1 card from the top of their Deck to the Graveyard for each \"Malice Ascendant\" in your Graveyard.",
    condition: (g) => {
      return ((g.phase === "standby") && !((g.isMyTurn != null && g.isMyTurn !== false)));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "both",
          where: "deck",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Malice Ascendant" });
