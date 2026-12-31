// GENERATED from 83061014.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(83061014, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Neither player can Special Summon monsters with 1800 or less ATK.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            kind: "monster",
            atkMax: 1800,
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
}, { name: "Numen erat Testudo" });
