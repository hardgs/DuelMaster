// GENERATED from 53039326.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(53039326, (c) => {
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    event: "phase_start",
    description: "During each of your End Phases, destroy this card unless you reveal 1 \"Iron Core of Koa'ki Meiru\" in your hand. Each time a \"Koa'ki Meiru\" monster on the field is destroyed during the End Phase, its owner can add 1 \"Koa'ki Meiru\" monster from their Deck to their hand.",
    condition: (g) => {
      return ((g.phase === "end") && g.isMyTurn);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Iron Core Specimen Lab" });
