// GENERATED from 14470845.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(14470845, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon 2 \"Ojama Tokens\" (Beast/LIGHT/Level 2/ATK 0/DEF 1000) to your opponent's field in Defense Position.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "opponent",
          where: "deck",
          filter: {
            where: "field",
            who: "opponent",
            kind: "monster",
            pos: "defense",
            attribute: "LIGHT",
            names: ["ojama tokens"],
            level: 2,
            atk: 0,
            isToken: true,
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
    description: "You can banish this card from your GY;",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
        from: "grave",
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
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            names: ["ojama"],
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
}, { name: "Ojama Duo" });
