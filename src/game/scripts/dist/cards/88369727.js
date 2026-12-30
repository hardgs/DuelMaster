// GENERATED from 88369727.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(88369727, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Return it to the Deck.",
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
}, { name: "Foolish Return" });
