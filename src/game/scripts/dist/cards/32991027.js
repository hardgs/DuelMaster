// GENERATED from 32991027.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(32991027, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon this card from your hand in Defense Position.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "control",
          who: "me",
          filter: {
            where: "field",
            who: "both",
            kind: "monster",
            names: ["ice barrier"],
          },
          n: {
            min: 1,
            max: 1,
          },
        }, {
          t: "control",
          who: "me",
          filter: {
            where: "field",
            who: "both",
            kind: "monster",
            names: ["ice barrier"],
          },
          n: {
            min: 1,
            max: 1,
          },
        }],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "defense",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 Level 5 or lower \"Ice Barrier\" monster from your hand or GY.",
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
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            names: ["ice barrier"],
            levelMax: 5,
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
}, { name: "Georgius, Swordman of the Ice Barrier" });
