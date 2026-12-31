// GENERATED from 96235275.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(96235275, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If this card attacks an opponent's monster, it gains 300 ATK during the Damage Step only.",
    stat: {
      atk: 300,
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during your End Phase: Send the top 2 cards of your Deck to the Graveyard.",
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
}, { name: "Jain, Lightsworn Paladin" });
