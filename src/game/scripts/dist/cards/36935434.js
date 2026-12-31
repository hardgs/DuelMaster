// GENERATED from 36935434.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(36935434, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Activate only if a monster on your side of the field is destroyed by battle. Special Summon 1 \"Cyber Ogre\" from your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["cyber ogre"],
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
}, { name: "Byroad Sacrifice" });
