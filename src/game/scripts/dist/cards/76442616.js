// GENERATED from 76442616.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(76442616, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If there is a face-up \"HERO\" monster on the field: Special Summon 2 Level 4 or lower \"Elemental HERO\" monsters from your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["elemental hero"],
            kind: "monster",
            levelMax: 4,
          },
          n: {
            min: 2,
            max: 2,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "HERO's Bond" });
