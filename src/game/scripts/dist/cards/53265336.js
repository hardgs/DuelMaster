// GENERATED from 53265336.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(53265336, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Special Summon 1 \"Solfachord\" Pendulum Monster from your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            names: ["solfachord"],
            typeInc: "Pendulum",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Solfachord Scale" });
