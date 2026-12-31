// GENERATED from 42517468.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(42517468, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is sent from the hand or field to the GY: You can activate this effect; each player draws 1 card, then each player discards 1 card, then, if you discarded an \"Ojama\" card, you can choose 1 opponent's unused Monster Zone, and it cannot be used until the end of your opponent's turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "both",
      });
    },
  });
}, { name: "Ojama Pink" });
