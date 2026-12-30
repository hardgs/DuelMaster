// GENERATED from 52782439.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(52782439, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Add 1 \"Special Schedule\" or \"Urgent Schedule\" from your Deck to your hand",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            names: ["special schedule"],
            exclude: "deck",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
  c.activate({
    range: ["hand"],
    description: "you can Special Summon 1 \"Diagram Token\" (Machine/EARTH/Level 10/ATK 3000/DEF 3000) to your opponent's field.",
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
          who: "opponent",
          where: "deck",
          filter: {
            where: "field",
            who: "opponent",
            kind: "monster",
            attribute: "EARTH",
            names: ["diagram token"],
            level: 10,
            atk: 3000,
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
}, { name: "Exceptional Schedule" });
