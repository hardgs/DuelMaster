// GENERATED from 90615639.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(90615639, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Shuffle your Deck, then excavate the top card of your Deck, and if it is a monster that can be Normal Summoned/Set, Special Summon it. If it wasn't, or couldn't be Special Summoned, place it on the top or bottom of the Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Time Dimension Hole" });
