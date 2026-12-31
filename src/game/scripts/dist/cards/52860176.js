// GENERATED from 52860176.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(52860176, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Tribute this face-up card; take control of all face-up Level 3 or lower monsters your opponent currently controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "control",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
            levelMax: 3,
            faceUp: true,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        who: "me",
      });
    },
  });
}, { name: "Possessed Dark Soul" });
