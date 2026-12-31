// GENERATED from 47961808.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(47961808, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Neither player can Special Summon monsters, except FIRE monsters.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            attribute: "FIRE",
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
}, { name: "Barrier Statue of the Inferno" });
