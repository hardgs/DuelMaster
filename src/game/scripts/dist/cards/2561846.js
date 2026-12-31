// GENERATED from 2561846.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(2561846, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Place 1 A-Counter on 1 face-up monster on your opponent's side of the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "counter",
        mode: "add",
        kind: "A",
        n: 1,
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Corruption Cell \"A\"" });
