// GENERATED from 70138455.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(70138455, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Tribute this face-up card to select and destroy 2 face-up monsters with an ATK 1000 or less.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Blast Juggler" });
