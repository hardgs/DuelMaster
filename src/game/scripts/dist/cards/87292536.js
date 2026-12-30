// GENERATED from 87292536.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(87292536, (c) => {
  c.ignition({
    range: ["monster"],
    description: "you can add 1 \"X-Saber\" monster from your Graveyard to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
            names: ["x-saber"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "XX-Saber Ragigura" });
