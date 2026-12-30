// GENERATED from 76589546.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(76589546, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon this card from your hand, then, if 2 or more monsters on the field were destroyed by that card effect",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "you can Special Summon 1 \"Overflow Token\" (Dragon/DARK/Level 1/ATK 0/DEF 0).",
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
            attribute: "DARK",
            names: ["overflow token"],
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
}, { name: "Overflow Dragon" });
