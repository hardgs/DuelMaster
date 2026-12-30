// GENERATED from 22953211.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(22953211, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Bellcat Token\" (Machine/WIND/Level 4/ATK 2000/DEF 2000) in Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "both",
          where: "deck",
          filter: {
            where: "field",
            who: "both",
            kind: "monster",
            pos: "defense",
            attribute: "WIND",
            names: ["bellcat token"],
            level: 4,
            atk: 2000,
            isToken: true,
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
}, { name: "Bellcat Fighter" });
