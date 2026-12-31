// GENERATED from 91985515.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(91985515, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Tribute 1 \"Koa'ki Meiru\" monster to add 1 \"Iron Core of Koa'ki Meiru\" from your Deck or Graveyard to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "me",
          where: ["deck", "grave", "hand"],
          filter: {
            names: ["koa'ki meiru", "iron core of koa'ki meiru"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Koa'ki Meiru Initialize!" });
