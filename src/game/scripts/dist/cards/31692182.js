// GENERATED from 31692182.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(31692182, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can return 1 \"Iron Core of Koa'ki Meiru\" from your hand to the top of the Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: {
            names: ["iron core of koa'ki meiru"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "top",
      });
    },
  });
}, { name: "Koa'ki Meiru Hydro Barrier" });
