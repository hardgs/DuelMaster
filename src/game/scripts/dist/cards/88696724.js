// GENERATED from 88696724.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(88696724, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon 1 corresponding EARTH Fusion Monster from your Extra Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            where: "extra",
            who: "me",
            kind: "monster",
            attribute: "EARTH",
            isFusion: true,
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
}, { name: "The Earth - Hex-Sealed Fusion" });
