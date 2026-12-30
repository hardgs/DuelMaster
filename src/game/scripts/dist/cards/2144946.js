// GENERATED from 2144946.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(2144946, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can add 1 \"F.A.\" card from your Deck to your hand, except \"F.A. Off-Road Grand Prix\".",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "event",
          event: "destroyed",
        }, {
          t: "event",
          event: ["destroyed"],
        }],
      });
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
            names: ["f.a."],
            exclude: "f.a. off-road grand prix",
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
}, { name: "F.A. Off-Road Grand Prix" });
