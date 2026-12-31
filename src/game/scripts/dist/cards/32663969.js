// GENERATED from 32663969.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(32663969, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "When a monster your opponent controls is destroyed by battle and sent to the Graveyard, you can send 1 monster you control to the Graveyard to destroy 1 monster your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Domino Effect" });
