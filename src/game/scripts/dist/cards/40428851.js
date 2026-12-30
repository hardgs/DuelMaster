// GENERATED from 40428851.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(40428851, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon 1 \"Ancient Warriors\" monster from your Deck, except \"Ancient Warriors - Virtuous Liu Xuan\".",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "control",
          who: "opponent",
          filter: {
            where: "field",
            who: "opponent",
            kind: "monster",
            names: ["ancient warriors"],
          },
          n: {
            min: 1,
            max: 1,
          },
        }, {
          t: "controlCompare",
          who: "opponent",
          filter: {
            kind: "monster",
            where: "monster",
          },
          op: ">",
        }],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            names: ["ancient warriors"],
            exclude: "ancient warriors - virtuous liu xuan",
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
  c.ignition({
    range: ["monster"],
    description: "You can draw 1 card.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "shared",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Ancient Warriors - Virtuous Liu Xuan" });
