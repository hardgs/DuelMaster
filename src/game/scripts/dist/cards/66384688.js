// GENERATED from 66384688.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(66384688, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can add up to 2 face-up \"Majespecter\" Pendulum Monsters from your Extra Deck to your hand",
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
            names: ["majespecter"],
            typeInc: "Pendulum",
            exclude: "extra deck",
          },
          n: {
            min: 0,
            max: 2,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Majespecter Orthrus - Nue" });
