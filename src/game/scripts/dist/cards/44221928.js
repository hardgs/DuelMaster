// GENERATED from 44221928.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(44221928, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "This card can be used to Ritual Summon any WIND Ritual Monster. You must also Tribute monsters from your hand or field whose total Levels exactly equal the Level of the Ritual Monster you Ritual Summon.",
    operation: async (g) => {
      await kit_op(g, {
        op: "extraSummon",
        kind: "ritual",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            attribute: "WIND",
            kind: "monster",
            isRitual: true,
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
}, { name: "Breath of Acclamation" });
