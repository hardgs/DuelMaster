// GENERATED from 9113513.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_op } from '../kit.js';

export default defineCard(9113513, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If you control no monsters: Fusion Summon 1 \"Melodious\" Fusion Monster from your Extra Deck, using 2 monsters from your hand and/or Deck as Fusion Material.",
    condition: (g) => {
      return (len(g.monsters(g.player)) === 0);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "extraSummon",
        kind: "fusion",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            names: ["melodious"],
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
          where: ["deck", "hand"],
          filter: {
            kind: "monster",
          },
          n: {
            min: 2,
            max: 2,
          },
        },
      });
    },
  });
  c.activate({
    range: ["grave"],
    speed: 1,
    description: "During the End Phase of this turn, destroy the monster Fusion Summoned by this effect, and if you do, if all the Fusion Materials that were used for its Fusion Summon are in your GY, you can Special Summon all of them.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Ostinato" });
