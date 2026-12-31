// GENERATED from 24220368.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(24220368, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of these effects (but you can only use each effect of \"Gem-Knight Dispersion\" once per turn); ● Fusion Summon 1 \"Gem-Knight\" Fusion Monster from your Extra Deck, using monsters from your hand or field. Up to 2 monsters from your Deck/Extra Deck can be used, if they are non-Rock \"Gem-Knigh",
    operation: async (g) => {
      await kit_op(g, {
        op: "extraSummon",
        kind: "fusion",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            names: ["gem-knight"],
            kind: "monster",
            isFusion: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        mats: {
          t: "cards",
          who: "me",
          where: ["hand", "monster"],
          filter: {
            kind: "monster",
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
}, { name: "Gem-Knight Dispersion" });
