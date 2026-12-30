// GENERATED from 93192592.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(93192592, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 2 \"Yummy\" monsters from your GY, but negate their effects.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "shared",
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
            names: ["yummy"],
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
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "Special Summon up to 2 \"Yummy\" monsters from your GY.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
        who: "opponent",
      });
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
            names: ["yummy"],
          },
          n: {
            min: 0,
            max: 2,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Lollipo★Yummy Way" });
