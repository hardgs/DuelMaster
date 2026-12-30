// GENERATED from 69550259.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(69550259, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Speedroid Token\" (Machine/WIND/ATK 0/DEF 0) with a Level equal to the original Level of the Synchro Monster that used this card as material.",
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
            attribute: "WIND",
            names: ["speedroid token"],
            atk: 0,
            isSynchro: true,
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
}, { name: "Speedroid Block-n-Roll" });
