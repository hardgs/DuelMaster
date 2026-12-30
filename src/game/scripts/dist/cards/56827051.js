// GENERATED from 56827051.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(56827051, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Nekroz\" monster from your Deck to your hand, except a Ritual Monster.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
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
            names: ["nekroz"],
            exclude: "a ritual monster",
            isRitual: true,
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
}, { name: "Ariel, Priestess of the Nekroz" });
