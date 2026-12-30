// GENERATED from 18905769.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(18905769, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Wyvern Token\" (Dragon/LIGHT/Level 1/ATK 400/DEF 400).",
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
            attribute: "LIGHT",
            names: ["wyvern token"],
            level: 1,
            atk: 400,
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
}, { name: "Guivre" });
