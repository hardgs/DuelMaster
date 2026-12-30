// GENERATED from 4450854.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(4450854, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Add up to 3 face-up \"Qli\" Pendulum Monster Cards from your Extra Deck to your hand.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            where: "extra",
            who: "me",
            kind: "monster",
            faceUp: true,
            names: ["qli"],
            typeInc: "Pendulum",
            exclude: "extra deck",
          },
          n: {
            min: 0,
            max: 3,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Qlimate Change" });
