// GENERATED from 84816244.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(84816244, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Data Acorn Token\" (Cyberse/DARK/Level 1/ATK 0/DEF 0).",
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
            names: ["data acorn token"],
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
}, { name: "Datacorn" });
