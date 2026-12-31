// GENERATED from 4450854.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(4450854, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Add up to 3 face-up \"Qli\" Pendulum Monster Cards from your Extra Deck to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            names: ["qli"],
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 3,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Qlimate Change" });
