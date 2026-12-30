// GENERATED from 6595475.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(6595475, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Send 1 card from your hand to the GY;",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        who: "me",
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
            min: 0,
            max: 2,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Onomatopaira" });
