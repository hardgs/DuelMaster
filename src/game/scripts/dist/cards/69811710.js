// GENERATED from 69811710.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(69811710, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"World Legacy Token\" (Machine/DARK/Level 1/ATK 0/DEF 0) to both players' fields in Defense Position.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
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
            names: ["world legacy token"],
            level: 1,
            atk: 0,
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
}, { name: "Girsu, the Orcust Mekk-Knight" });
