// GENERATED from 81759748.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(81759748, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Once per turn, you can increase the Level of 1 face-up Insect-Type monster you control by 2, until the End Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "level",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            race: "Insect",
            kind: "monster",
            level: 1,
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        delta: 2,
        dur: "end_turn",
      });
    },
  });
}, { name: "Dark Spider" });
