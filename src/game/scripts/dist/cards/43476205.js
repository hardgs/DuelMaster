// GENERATED from 43476205.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(43476205, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "● During your turn: Target 1 \"Raidraptor\" Xyz Monster you control; Special Summon from your Extra Deck, 1 \"Raidraptor\" monster that is 1 Rank higher than that target, by using that target as the Xyz Material.\n● During your opponent's turn: Target 1 Xyz Monster your opponent controls with no Xyz Mate",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["extra", "deck"],
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "control",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
            isXyz: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        who: "me",
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["extra", "deck"],
          filter: {
            kind: "monster",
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
}, { name: "Rank-Up-Magic Revolution Force" });
