// GENERATED from 88369727.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(88369727, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Select 1 card in your opponent's Graveyard. Return it to the Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "shuffle",
      });
    },
  });
}, { name: "Foolish Return" });
