// GENERATED from 40633084.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(40633084, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Tribute 1 non-Token Insect monster; Special Summon up to 1 \"Beetrooper Token\" (Insect/EARTH/Level 3/ATK 1000/DEF 1000) for every 1000 original ATK of that Tributed monster.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          race: "Insect",
          kind: "monster",
          notToken: true,
          isToken: true,
        },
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
            names: ["beetrooper token"],
            race: "Insect",
            attribute: "EARTH",
            kind: "monster",
            level: 3,
            isToken: true,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Beetrooper Squad" });
