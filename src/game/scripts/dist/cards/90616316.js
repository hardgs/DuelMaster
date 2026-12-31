// GENERATED from 90616316.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(90616316, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When this card is discarded to the GY: You can Special Summon it in face-down Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
  c.ignition({
    range: ["hand"],
    description: "When this card is flipped face-up: You can reveal 1 \"Fabled\" monster in your hand; send 1 \"Fabled\" monster from your Deck to the GY.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "deck",
          filter: {
            names: ["fabled"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "The Fabled Peggulsus" });
