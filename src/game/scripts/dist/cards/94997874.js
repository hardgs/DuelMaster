// GENERATED from 94997874.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(94997874, (c) => {
  c.trigger({
    range: ["monster", "hand"],
    speed: 1,
    event: "phase_start",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during your End Phase: You can Special Summon 1 Flip monster from your hand or Graveyard in face-down Defense Position.",
    condition: (g) => {
      return ((g.phase === "end") && g.isMyTurn);
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["During either player's turn: You can target 1 face-down monster on the field; ch", "During either player's turn: You can target 1 face-up monster on the field; chan"], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "changePos",
          sel: {
            t: "event",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          pos: "facedown",
        });
      }
    },
  });
}, { name: "Prediction Princess Tarotrei" });
