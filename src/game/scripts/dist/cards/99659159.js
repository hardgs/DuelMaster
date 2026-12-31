// GENERATED from 99659159.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(99659159, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Each monster you control that is equipped with a \"Dragunity\" monster(s) gains 500 ATK.",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            names: ["dragunity"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 500,
        dur: "end_turn",
      });
    },
  });
}, { name: "Dragon Mastery" });
