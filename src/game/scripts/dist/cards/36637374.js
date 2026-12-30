// GENERATED from 36637374.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(36637374, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Discard 1 card",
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
          who: "both",
          where: "extra",
          filter: {
            where: "extra",
            who: "both",
            kind: "monster",
            pos: "defense",
            names: ["despia"],
            exclude: "fusion monsters",
            isFusion: true,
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
}, { name: "Branded Opening" });
