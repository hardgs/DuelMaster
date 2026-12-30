// GENERATED from 4729591.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(4729591, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon 1 \"Appliancer\" Link Monster from your GY, except \"Appliancer Kappa Scale\".",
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
            names: ["appliancer"],
            exclude: "appliancer kappa scale",
            isLink: true,
          },
          n: {
            min: 1,
            max: 1,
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
            names: ["appliancer"],
            levelMax: 4,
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
}, { name: "Appliancer Kappa Scale" });
