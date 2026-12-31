// GENERATED from 31615285.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(31615285, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Cannot be Special Summoned. While another Plant monster is on the field, neither player can Special Summon monsters.",
    operation: async (g) => {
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
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Cactus Bouncer" });
