// GENERATED from 73575650.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(73575650, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "and if you do, add 1 Flip monster from your Deck to your hand with the same Attribute, but a different name, as that monster before it was sent to the GY.",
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
            exclude: "deck",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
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
}, { name: "Subterror Succession" });
