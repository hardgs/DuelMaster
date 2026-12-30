// GENERATED from 86527709.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(86527709, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "shuffle them into the Deck",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 3,
          max: 3,
        },
        where: "banished",
        who: "me",
        filter: {
          where: "banished",
          who: "me",
          kind: "monster",
          race: "Insect",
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
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Insect Invitation" });
