// GENERATED from 38203732.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(38203732, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Add 2 face-up Pendulum Monsters with the same Pendulum Scale, but different names, from your Extra Deck to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 2,
            max: 2,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Pendulum Paradox" });
