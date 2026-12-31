// GENERATED from 64061284.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(64061284, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Fusion Summon 1 \"Ancient Gear\" Fusion Monster from your Extra Deck, using monsters from your hand or field as Fusion Material. If you use \"Ancient Gear Golem\" or \"Ancient Gear Golem - Ultimate Pound\" you control as Fusion Material, you can also use monsters from your Deck as material.",
    operation: async (g) => {
      await kit_op(g, {
        op: "extraSummon",
        kind: "fusion",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            names: ["ancient gear"],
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
}, { name: "Ancient Gear Fusion" });
