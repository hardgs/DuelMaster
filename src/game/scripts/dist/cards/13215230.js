// GENERATED from 13215230.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(13215230, (c) => {
  c.ignition({
    range: ["monster"],
    description: "When this card is changed from Attack Position to face-up Defense Position, select 1 monster your opponent controls and destroy it.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Dream Clown" });
