// GENERATED from 25578802.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(25578802, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "During each player's End Phase, the turn player can Special Summon 1 Level 4 Normal Monster from their hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            kind: "monster",
            level: 4,
            isNormal: true,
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
}, { name: "Two-Man Cell Battle" });
