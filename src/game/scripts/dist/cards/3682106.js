// GENERATED from 3682106.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(3682106, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Destroy 1 face-up card on the field that has an effect that negates Trap Cards' effects.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "trap",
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
}, { name: "Double Snare" });
