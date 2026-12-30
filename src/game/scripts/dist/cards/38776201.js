// GENERATED from 38776201.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(38776201, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Add 3 \"Sacred Beast\" monsters with different names from your Deck to your hand",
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
            names: ["sacred beast"],
            exclude: "deck",
          },
          n: {
            min: 3,
            max: 3,
          },
        },
        reveal: true,
      });
      await kit_op(g, {
        op: "discard",
        n: 2,
        who: "me",
      });
    },
  });
  c.activate({
    range: ["hand"],
    description: "You can banish it;",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
        },
        faceDown: false,
      });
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
            race: "Fiend",
            level: 10,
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
}, { name: "Sacred Beasts Released" });
