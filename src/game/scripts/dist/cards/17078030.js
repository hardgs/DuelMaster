// GENERATED from 17078030.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(17078030, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Monsters your opponent controls cannot attack if their ATK is less than or equal to the amount you paid.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "opponent",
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
        prop: "cannot_attack",
        dur: "end_turn",
      });
    },
  });
}, { name: "Wall of Revealing Light" });
