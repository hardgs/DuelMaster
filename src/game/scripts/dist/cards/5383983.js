// GENERATED from 5383983.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(5383983, (c) => {
  c.quick({
    range: ["monster"],
    description: "and if you do, destroy 1 card your opponent controls.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "field",
          filter: {
            where: "field",
            who: "opponent",
            kind: "any",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon up to 3 \"Vijam the Cubic Seed\" from your GY.",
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
            names: ["vijam the cubic seed"],
          },
          n: {
            min: 0,
            max: 3,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Divine Anima Infinity the Creation Cubic Overlord" });
