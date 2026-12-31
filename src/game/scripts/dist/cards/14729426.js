// GENERATED from 14729426.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(14729426, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Gain control of a monster that attacks this face-up Attack Position card, at the end of the Battle Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "control",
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
        who: "me",
      });
    },
  });
}, { name: "Interplanetary Invader \"A\"" });
