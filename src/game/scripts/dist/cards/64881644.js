// GENERATED from 64881644.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(64881644, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Melodious\" monster from your Deck to your hand, except \"Refrain the Melodious Songstress\".",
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
            names: ["melodious"],
            exclude: "refrain the melodious songstress",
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
  c.ignition({
    range: ["monster"],
    description: "You can place this card in your Pendulum Zone.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "pendulumSet",
        sel: {
          t: "self",
        },
      });
    },
  });
}, { name: "Refrain the Melodious Songstress" });
