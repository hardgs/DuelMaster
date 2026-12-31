// GENERATED from 74952447.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(74952447, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Neither player can Special Summon monsters with 1800 or more ATK.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            kind: "monster",
            atkMin: 1800,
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
}, { name: "Testudo erat Numen" });
