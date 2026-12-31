// GENERATED from 69526976.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(69526976, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Cannot be destroyed by battle with a monster, unless that monster has a higher Level.",
    props: ["indestructible_battle"],
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during your Standby Phase: You can increase this card's Level by 1.",
    condition: (g) => {
      return ((g.phase === "standby") && g.isMyTurn);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "level",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        delta: 1,
        dur: "end_turn",
      });
    },
  });
}, { name: "Cupid Dunk" });
