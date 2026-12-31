// GENERATED from 57774843.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(57774843, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can pay 1000 LP; destroy all other cards on the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            excludeSelf: true,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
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
    description: "during your End Phase: Send the top 4 cards of your Deck to the GY.",
    condition: (g) => {
      return ((g.phase === "end") && g.isMyTurn);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "mill",
        who: "me",
        n: 4,
      });
    },
  });
}, { name: "Judgment Dragon" });
