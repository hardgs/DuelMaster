// GENERATED from 62271284.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(62271284, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Destroy all monsters on the field, except face-up Attack Position Normal Monsters.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            where: "field",
            who: "both",
            kind: "monster",
            faceUp: true,
            pos: "attack",
            exclude: "face-up attack position normal monsters",
            isNormal: true,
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
}, { name: "Justi-Break" });
