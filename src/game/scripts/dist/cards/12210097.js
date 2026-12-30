// GENERATED from 12210097.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(12210097, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "shuffle them into the Deck, then if your opponent controls a monster, make them Tribute 1 monster they control (their choice).",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 4,
          max: 4,
        },
        where: "grave",
        who: "me",
        filter: {
          where: "grave",
          who: "me",
          kind: "monster",
          names: ["mitsurugi"],
          exclude: "mitsurugi sacred boundary",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "target",
        },
        pos: "shuffle",
      });
    },
  });
}, { name: "Mitsurugi Sacred Boundary" });
