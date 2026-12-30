// GENERATED from 46037983.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(46037983, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can banish this card you control;",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
        from: "field",
      }) === false)) {
        return false;
      }
      return true;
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
            race: "Fish",
            attribute: "LIGHT",
            names: ["paces, light of the ghoti"],
            exclude: "paces, light of the ghoti",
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
    range: ["banished"],
    description: "You can Special Summon this banished card.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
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
}, { name: "Paces, Light of the Ghoti" });
