// GENERATED from 93020401.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(93020401, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Mekk-Knight\" monster from your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            names: ["mekk-knight"],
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
}, { name: "Mekk-Knight Orange Sunset" });
