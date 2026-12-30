// GENERATED from 14517422.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(14517422, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Special Summon 1 \"Darklord\" monster from your GY in Defense Position.",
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
            pos: "defense",
            names: ["darklord"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "defense",
      });
    },
  });
}, { name: "Darklord Contact" });
