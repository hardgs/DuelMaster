// GENERATED from 46173679.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(46173679, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Special Summon 2 \"Doomsday Tokens\" (Fiend/DARK/Level 1/ATK 0/DEF 0) in Defense Position.",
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
            attribute: "DARK",
            names: ["doomsday tokens"],
            level: 1,
            atk: 0,
            isToken: true,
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
}, { name: "Fires of Doomsday" });
