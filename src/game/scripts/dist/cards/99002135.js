// GENERATED from 99002135.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(99002135, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Return 1 \"Iron Core of Koa'ki Meiru\" from your Graveyard to the Deck. Special Summon 1 Level 4 or lower \"Koa'ki Meiru\" monster from your hand or your Graveyard.",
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
        pos: "shuffle",
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["grave", "hand"],
          filter: {
            names: ["koa'ki meiru"],
            kind: "monster",
            levelMax: 4,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Urgent Synthesis" });
