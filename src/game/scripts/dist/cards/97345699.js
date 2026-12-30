// GENERATED from 97345699.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(97345699, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Banish all cards in your opponent's hand face-up, until the End Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "opponent",
          where: "field",
          filter: {
            where: "field",
            who: "opponent",
            kind: "any",
            faceUp: true,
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
  c.ignition({
    range: ["monster"],
    description: "Your opponent cannot activate monster effects this turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "lock",
        who: "opponent",
        kind: "monster",
        dur: "end_turn",
      });
    },
  });
}, { name: "Vesper Girsu" });
