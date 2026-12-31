// GENERATED from 66975205.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(66975205, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "\"Yummy\" monsters you control gain 500 ATK for each LIGHT Beast monster on the field. If you control a Link-1 monster: You can target 1 Level 1 \"Yummy\" monster in your GY; Special Summon it.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["yummy"],
          kind: "monster",
          level: 1,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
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
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If this card is in your GY: You can target 2 \"Yummy\" monsters in your GY and/or banishment; place this card, and them, on the bottom of the Deck in any order.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: ["grave", "banished"],
        who: "me",
        filter: {
          names: ["yummy"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Yummyusment☆Mignon" });
