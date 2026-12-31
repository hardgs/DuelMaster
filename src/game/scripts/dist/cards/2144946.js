// GENERATED from 2144946.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(2144946, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Increase the Levels of all \"F.A.\" monsters on the field by 2 during the Main Phase only. You can only use each of the following effects of \"F.A. Off-Road Grand Prix\" once per turn.\n● When a \"F.A.\" monster you control is destroyed by battle: You can discard 1 random card from your opponent's hand.\n● ",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: [],
      });
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["f.a."],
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
