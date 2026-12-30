// GENERATED from 23837054.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(23837054, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon 2 \"Ogdoadic Tokens\" (Reptile/DARK/Level 2/ATK 0/DEF 0), OR if you have 8 or more \"Ogdoadic\" monsters with different names in your GY",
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
          who: "me",
          where: "grave",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
            attribute: "DARK",
            names: ["ogdoadic tokens"],
            level: 2,
            atk: 0,
            isToken: true,
          },
          n: {
            min: 8,
            max: 99,
            minOnly: true,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
            race: "Reptile",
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
}, { name: "Ogdoadic Calling" });
