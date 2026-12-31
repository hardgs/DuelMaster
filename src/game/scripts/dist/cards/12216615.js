// GENERATED from 12216615.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(12216615, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Activate only when your opponent's monster declares an attack if you have 2 or more \"Iron Core of Koa'ki Meiru\" in your Graveyard. Destroy all face-up Attack Position monsters your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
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
}, { name: "Koa'ki Meiru Shield" });
