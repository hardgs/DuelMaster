// GENERATED from 95081386.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(95081386, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If your opponent controls exactly 3 cards: Activate 1 of these effects; ● This turn, your monsters cannot be destroyed by battle.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "indestructible_battle",
        dur: "end_turn",
      });
    },
  });
}, { name: "Three Strikes Barrier" });
