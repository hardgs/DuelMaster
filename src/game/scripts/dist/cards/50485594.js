// GENERATED from 50485594.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(50485594, (c) => {
  c.ignition({
    range: ["spell"],
    description: "add 2 face-up Pendulum Monster Cards with the same name from your Extra Deck to your hand.",
    limit: {
      count: 1,
      per: "duel",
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
            typeInc: "Pendulum",
            exclude: "extra deck",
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
}, { name: "Rescue Hamster" });
